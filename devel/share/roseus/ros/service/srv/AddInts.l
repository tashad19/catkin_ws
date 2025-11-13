;; Auto-generated. Do not edit!


(when (boundp 'service::AddInts)
  (if (not (find-package "SERVICE"))
    (make-package "SERVICE"))
  (shadow 'AddInts (find-package "SERVICE")))
(unless (find-package "SERVICE::ADDINTS")
  (make-package "SERVICE::ADDINTS"))
(unless (find-package "SERVICE::ADDINTSREQUEST")
  (make-package "SERVICE::ADDINTSREQUEST"))
(unless (find-package "SERVICE::ADDINTSRESPONSE")
  (make-package "SERVICE::ADDINTSRESPONSE"))

(in-package "ROS")





(defclass service::AddIntsRequest
  :super ros::object
  :slots (_a _b ))

(defmethod service::AddIntsRequest
  (:init
   (&key
    ((:a __a) 0)
    ((:b __b) 0)
    )
   (send-super :init)
   (setq _a (round __a))
   (setq _b (round __b))
   self)
  (:a
   (&optional __a)
   (if __a (setq _a __a)) _a)
  (:b
   (&optional __b)
   (if __b (setq _b __b)) _b)
  (:serialization-length
   ()
   (+
    ;; int32 _a
    4
    ;; int32 _b
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int32 _a
       (write-long _a s)
     ;; int32 _b
       (write-long _b s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int32 _a
     (setq _a (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; int32 _b
     (setq _b (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;;
   self)
  )

(defclass service::AddIntsResponse
  :super ros::object
  :slots (_sum ))

(defmethod service::AddIntsResponse
  (:init
   (&key
    ((:sum __sum) 0)
    )
   (send-super :init)
   (setq _sum (round __sum))
   self)
  (:sum
   (&optional __sum)
   (if __sum (setq _sum __sum)) _sum)
  (:serialization-length
   ()
   (+
    ;; int32 _sum
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int32 _sum
       (write-long _sum s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int32 _sum
     (setq _sum (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;;
   self)
  )

(defclass service::AddInts
  :super ros::object
  :slots ())

(setf (get service::AddInts :md5sum-) "f0b6d69ea10b0cf210cb349d58d59e8f")
(setf (get service::AddInts :datatype-) "service/AddInts")
(setf (get service::AddInts :request) service::AddIntsRequest)
(setf (get service::AddInts :response) service::AddIntsResponse)

(defmethod service::AddIntsRequest
  (:response () (instance service::AddIntsResponse :init)))

(setf (get service::AddIntsRequest :md5sum-) "f0b6d69ea10b0cf210cb349d58d59e8f")
(setf (get service::AddIntsRequest :datatype-) "service/AddIntsRequest")
(setf (get service::AddIntsRequest :definition-)
      "int32 a
int32 b

---

int32 sum

")

(setf (get service::AddIntsResponse :md5sum-) "f0b6d69ea10b0cf210cb349d58d59e8f")
(setf (get service::AddIntsResponse :datatype-) "service/AddIntsResponse")
(setf (get service::AddIntsResponse :definition-)
      "int32 a
int32 b

---

int32 sum

")



(provide :service/AddInts "f0b6d69ea10b0cf210cb349d58d59e8f")


