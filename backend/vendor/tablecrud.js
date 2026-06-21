const { connectDB, disconnectDB } = require("../configurations/connectpg");
const { noTryCatch } = require("../functions/notrycatch");

const customError = require("../functions/customerror");
const { add_query } = require("../crud_query/add");
const {display_query}=require("../crud_query/display")
const { decodeJWT } = require("../functions/createJWT");
const { encrypt } = require("../functions/decryptencryptpassword");
const { update_query } = require("../crud_query/update");
const { delete_query } = require("../crud_query/delete");

const add_table = noTryCatch(async (req, res) => {
  const client = await connectDB();
  const { t_name, capacity, type } = req.body;
  console.log(req.user)
  const r_username = req.user.username;
  await client.query(
    ` create table if not exists FOOD_TABLE (
        id serial primary key,
        t_name varchar(100) not null ,
        type varchar(100) default 'steel chair',
        qr_code text not null unique,
        capacity int not null ,
        r_username varchar(100) references vendor_CREDENTIAL(username) on delete cascade on update cascade,
        unique(r_username,t_name))`
  );


  const qr_code = await encrypt(r_username + t_name);
  const { query, values } = await add_query(
    { r_username, t_name, capacity, qr_code, type },
    "FOOD_TABLE"
  );

  await client.query(query, values);
  res.json("Table added successfully");
});

const display_table = noTryCatch(async (req, res) => {
  const where_conditions = ["type","capacity","t_name","id","r_username",];
  const order_conditions = ["capacity", "id",'type','t_name','r_username'];
   //req.query.r_username=req.user.username
  const {query,values}=await display_query('FOOD_TABLE',where_conditions,order_conditions,req.query)
  const client = await connectDB();
  const pgres = await client.query(
query,values
  );
  res.json(pgres.rows);
});

const update_table = noTryCatch(async (req, res,next) => {
  const r_username=req.user.username
    if(!req.body.find)
    req.body.find={r_username}
  else
  req.body.find.r_username=r_username

    const where_conditions = ["r_username","id"];
    const set_conditions = ["capacity",'type','t_name'];
    if(!req.body.set)
    return next(new customError('provide what to update'))
    const client=await connectDB()
    const {query,values}=await update_query('FOOD_TABLE',set_conditions,where_conditions,req.body.set,req.body.find)
    if(values.length==0)
    return res.json({"msg":"already upto date"})
    const pgres=await client.query(
        query,values
          );
    res.json({"msg":"update successfull"})
});

const delete_table = noTryCatch(async (req, res) => {
  req.body.r_username = req.user.username;
  const where_conditions = ["r_username", "id", "type", "capacity", "t_name"];
  const delete_payload = req.body;
  const pool = await connectDB();
  const client = await pool.connect();

  // build where clause to find matching FOOD_TABLE ids
  let values = [];
  let index = 0;
  let where_query = Object.keys(delete_payload)
    .filter((f) => where_conditions.includes(f))
    .map((m) => {
      index++;
      values.push(delete_payload[m]);
      return `${m}=$${index}`;
    })
    .join(" AND ");
  where_query = where_query == "" ? "" : " WHERE " + where_query;

  const selectQuery = `SELECT id FROM FOOD_TABLE ${where_query}`;
  const selectRes = await client.query(selectQuery, values);
  const ids = selectRes.rows.map((r) => r.id);
  if (ids.length == 0) {
    client.release();
    return res.json({ msg: "data not found!!" });
  }

  try {
    await client.query("BEGIN");
    // delete dependent bookings first
    await client.query("DELETE FROM book_status WHERE t_id = ANY($1)", [ids]);

    // delete the table rows
    const { query, values: delValues } = await delete_query("FOOD_TABLE", where_conditions, delete_payload);
    const delRes = await client.query(query, delValues);
    await client.query("COMMIT");
    client.release();

    if (delRes.rowCount == 0) return res.json({ msg: "data not found!!" });
    
    res.json({ msg: "delete successfull" });
  } catch (err) {
    await client.query("ROLLBACK");
    client.release();
    throw err;
  }
});

module.exports = { add_table, display_table, update_table, delete_table };
