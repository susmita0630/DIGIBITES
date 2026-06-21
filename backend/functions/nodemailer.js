const nodemailer = require('nodemailer');
const customError = require('./customerror');
require('dotenv').config();

async function sendmail(gmail_id, code, next) {
    try {
        console.log('inside the nodemailer');

        // Create transporter using Gmail App Password
        const transport = nodemailer.createTransport({
            service: 'gmail',
            auth: {
                user: "bhojon75@gmail.com", // your Gmail address
                pass: "prbu qkdn croa yehe", // 16-char App Password
            },
        });

        const mailOptions = {
            from: "bhojon75@gmail.com",
            to: gmail_id,
            subject: 'Verification code',
            text: `${code}`,
            html: `<h1>${code}</h1>`, // HTML version of the code
        };

        const result = await transport.sendMail(mailOptions);
        return result;
    } catch (error) {
        throw new customError(500, error);
    }
}

module.exports = { sendmail };
