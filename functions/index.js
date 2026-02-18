const functions = require("firebase-functions");
const admin = require("firebase-admin");
const nodemailer = require("nodemailer");
const twilio = require("twilio");

admin.initializeApp();

// Email Configuration
const transporter = nodemailer.createTransport({
  host: functions.config().smtp.host || 'smtp.example.com',
  port: parseInt(functions.config().smtp.port) || 587,
  secure: functions.config().smtp.secure === 'true',
  auth: {
    user: functions.config().smtp.user || 'your-email@example.com',
    pass: functions.config().smtp.pass || 'your-password',
  },
});

// Twilio Configuration
const twilioClient = twilio(
  functions.config().twilio.account_sid || 'your_account_sid',
  functions.config().twilio.auth_token || 'your_auth_token'
);
const twilioPhoneNumber = functions.config().twilio.phone_number || '+1234567890';

/**
 * Cloud Function: sendEmail
 * Sends an email using nodemailer
 */
exports.sendEmail = functions.https.onCall(async (data, context) => {
  if (!data.to || !data.subject || !data.html) {
    throw new functions.https.HttpsError(
      "invalid-argument",
      "Missing required fields: to, subject, html"
    );
  }

  const mailOptions = {
    from: `"Joomia Shop" <${functions.config().smtp.user || 'your-email@example.com'}>`,
    to: data.to,
    subject: data.subject,
    html: data.html,
  };

  try {
    await transporter.sendMail(mailOptions);
    console.log(`Email sent successfully to ${data.to}`);
    return { success: true, message: "Email sent successfully" };
  } catch (error) {
    console.error("Error sending email:", error);
    throw new functions.https.HttpsError(
      "internal",
      "Failed to send email",
      error.message
    );
  }
});

/**
 * Cloud Function: sendOrderConfirmation
 * Sends order confirmation email
 */
exports.sendOrderConfirmation = functions.https.onCall(async (data, context) => {
  const { email, orderId, amount, deliveryAddress } = data;

  if (!email || !orderId || !amount) {
    throw new functions.https.HttpsError(
      "invalid-argument",
      "Missing required fields: email, orderId, amount"
    );
  }

  const htmlContent = `
    <div style="font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto;">
      <h2 style="color: #4CAF50;">Order Confirmation</h2>
      <p>Thank you for your order!</p>
      <div style="background-color: #f5f5f5; padding: 15px; border-radius: 5px; margin: 20px 0;">
        <p><strong>Order ID:</strong> ${orderId}</p>
        <p><strong>Amount:</strong> KES ${amount.toFixed(2)}</p>
        <p><strong>Delivery Address:</strong> ${deliveryAddress || 'Not specified'}</p>
      </div>
      <p>We will notify you once your order is shipped.</p>
      <p>Best regards,<br/>Joomia Shop Team</p>
    </div>
  `;

  const mailOptions = {
    from: `"Joomia Shop" <${functions.config().smtp.user || 'your-email@example.com'}>`,
    to: email,
    subject: `Order Confirmation - ${orderId}`,
    html: htmlContent,
  };

  try {
    await transporter.sendMail(mailOptions);
    console.log(`Order confirmation email sent to ${email}`);
    return { success: true, message: "Order confirmation email sent" };
  } catch (error) {
    console.error("Error sending order confirmation:", error);
    throw new functions.https.HttpsError(
      "internal",
      "Failed to send order confirmation",
      error.message
    );
  }
});

/**
 * Cloud Function: sendConfirmationSms
 * Sends payment confirmation SMS using Twilio
 */
exports.sendConfirmationSms = functions.https.onCall(async (data, context) => {
  const { phone, orderId, amount } = data;

  if (!phone || !orderId || !amount) {
    throw new functions.https.HttpsError(
      "invalid-argument",
      "Missing required fields: phone, orderId, amount"
    );
  }

  try {
    const message = await twilioClient.messages.create({
      body: `Payment confirmed for order ${orderId}, amount KES ${amount}. Thank you for shopping with Joomia!`,
      from: twilioPhoneNumber,
      to: phone,
    });
    console.log(`SMS sent successfully: ${message.sid}`);
    return { success: true, message: "SMS sent successfully" };
  } catch (error) {
    console.error("Error sending SMS:", error);
    throw new functions.https.HttpsError(
      "internal",
      "Failed to send SMS",
      error.message
    );
  }
});
