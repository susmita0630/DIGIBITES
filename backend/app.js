const express = require('express')
const { connectDB } = require("./configurations/connectpg.js");
const app = express()
const cookieParser = require('cookie-parser')
const { error_middleware } = require('./middleware/error.js');
const adminroute = require('./router/adminrouter.js')
const vendorrouter = require('./router/vendorrouter.js')
const customerrouter = require('./router/customerrouter.js')
const commonrouter = require('./router/commonrouter.js')
const connectfirebase = require('./configurations/connectfirebase.js');
const { customError } = require('./functions/customerror.js');
const axios = require("axios");

//for parsing
app.use(express.json());
app.use(cookieParser());

//for the dotenv
require('dotenv').config()
//for cors
// require('cors')

app.use('/admin', adminroute)
app.use('/vendor', vendorrouter)
app.use('/customer', customerrouter)
app.use('/common', commonrouter)


app.get('/delete', async (req, res) => {
  const pool = await connectDB();
  try {
    // Get a list of all tables
    const result = await pool.query(`
        SELECT table_name
        FROM information_schema.tables
        WHERE table_schema = 'public'
          AND table_type = 'BASE TABLE'
      `);

    //   Drop each table
    for (let row of result.rows) {
      await pool.query(`DROP TABLE ${row.table_name} CASCADE`);
    }

    res.status(200).send('All tables deleted');
  } catch (error) {
    console.error('Error deleting tables:', error);
    res.status(500).send('Error deleting tables');
  }
});

app.get('/connection', async (req, res, next) => {
  const client = await connectDB()
  res.json(await client.query('SELECT * FROM pg_stat_activity'))
})

app.get('/restdelete', async (req, res, next) => {
  const client = await connectDB()
  res.json('hgchg')
})

app.post("/create-pidx", async (req, res) => {
  try {
    const { amount, purchaseOrderId, purchaseOrderName } = req.body;

    const response = await axios.post(
      "https://a.khalti.com/api/v2/epayment/initiate/",
      {
        return_url: "https://example.com/payment-redirect",
        website_url: "https://example.com",
        amount: amount,  
        purchase_order_id: purchaseOrderId,
        purchase_order_name: purchaseOrderName,
        customer_info: {
          name: "Test User",
          email: "test@example.com",
          phone: "9800000000"
        }
      },
      {
        headers: {
          Authorization: `Key ${process.env.KHALTI_SECRET_KEY}`,
          "Content-Type": "application/json"
        }
      }
    );

    res.json({
      success: true,
      pidx: response.data.pidx,
      raw: response.data
    });

  } catch (error) {
    console.error("PIDX ERROR:", error.response?.data || error.message);
    res.status(500).json({
      success: false,
      message: "Failed to generate PIDX",
      error: error.response?.data || error.message
    });
  }
});

app.use('/', async (req, res) => {
  return res.status(200).json({
    sucess: true,
    message: "Welcome to the API"
  })
})
//for the errors
app.use(error_middleware)

const PORT = process.env.PORT || 5000
const start = async () => {
  try {
    await connectfirebase();
    app.listen(PORT, () => {
      console.log("Connection success!!")
    })
  }
  catch (err) {
    console.log(err)
  }
}

start()




