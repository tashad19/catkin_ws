;; Auto-generated. Do not edit!


(when (boundp 'sensor_data::Temperature)
  (if (not (find-package "SENSOR_DATA"))
    (make-package "SENSOR_DATA"))
  (shadow 'Temperature (find-package "SENSOR_DATA")))
(unless (find-package "SENSOR_DATA::TEMPERATURE")
  (make-package "SENSOR_DATA::TEMPERATURE"))

(in-package "ROS")
;;//! \htmlinclude Temperature.msg.html


(defclass sensor_data::Temperature
  :super ros::object
  :slots (_celsius _fahrenheit ))

(defmethod sensor_data::Temperature
  (:init
   (&key
    ((:celsius __celsius) 0.0)
    ((:fahrenheit __fahrenheit) 0.0)
    )
   (send-super :init)
   (setq _celsius (float __celsius))
   (setq _fahrenheit (float __fahrenheit))
   self)
  (:celsius
   (&optional __celsius)
   (if __celsius (setq _celsius __celsius)) _celsius)
  (:fahrenheit
   (&optional __fahrenheit)
   (if __fahrenheit (setq _fahrenheit __fahrenheit)) _fahrenheit)
  (:serialization-length
   ()
   (+
    ;; float32 _celsius
    4
    ;; float32 _fahrenheit
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float32 _celsius
       (sys::poke _celsius (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _fahrenheit
       (sys::poke _fahrenheit (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float32 _celsius
     (setq _celsius (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _fahrenheit
     (setq _fahrenheit (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;;
   self)
  )

(setf (get sensor_data::Temperature :md5sum-) "04ad1652eb19db4489abda0d5fe86f32")
(setf (get sensor_data::Temperature :datatype-) "sensor_data/Temperature")
(setf (get sensor_data::Temperature :definition-)
      "float32 celsius
float32 fahrenheit

")



(provide :sensor_data/Temperature "04ad1652eb19db4489abda0d5fe86f32")


