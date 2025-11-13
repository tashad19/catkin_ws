// Auto-generated. Do not edit!

// (in-package sensor_data.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------

class Temperature {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.celsius = null;
      this.fahrenheit = null;
    }
    else {
      if (initObj.hasOwnProperty('celsius')) {
        this.celsius = initObj.celsius
      }
      else {
        this.celsius = 0.0;
      }
      if (initObj.hasOwnProperty('fahrenheit')) {
        this.fahrenheit = initObj.fahrenheit
      }
      else {
        this.fahrenheit = 0.0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type Temperature
    // Serialize message field [celsius]
    bufferOffset = _serializer.float32(obj.celsius, buffer, bufferOffset);
    // Serialize message field [fahrenheit]
    bufferOffset = _serializer.float32(obj.fahrenheit, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type Temperature
    let len;
    let data = new Temperature(null);
    // Deserialize message field [celsius]
    data.celsius = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [fahrenheit]
    data.fahrenheit = _deserializer.float32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 8;
  }

  static datatype() {
    // Returns string type for a message object
    return 'sensor_data/Temperature';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '04ad1652eb19db4489abda0d5fe86f32';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    float32 celsius
    float32 fahrenheit
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new Temperature(null);
    if (msg.celsius !== undefined) {
      resolved.celsius = msg.celsius;
    }
    else {
      resolved.celsius = 0.0
    }

    if (msg.fahrenheit !== undefined) {
      resolved.fahrenheit = msg.fahrenheit;
    }
    else {
      resolved.fahrenheit = 0.0
    }

    return resolved;
    }
};

module.exports = Temperature;
