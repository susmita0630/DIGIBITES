class customError extends Error {
  constructor(message, statusCode) {
    super(message);
    this.statusCode = statusCode || 500;
    this.isOperational = true;

    Error.captureStackTrace(this, this.constructor);
  }

  // Send error response directly
  send(res) {
    return res.status(this.statusCode).json({
      success: false,
      statusCode: this.statusCode,
      message: this.message,
    });
  }
}

module.exports = customError;
