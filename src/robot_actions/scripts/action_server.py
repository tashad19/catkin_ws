#!/usr/bin/env python3
import rospy
import actionlib
from robot_actions.msg import MoveRobotAction, MoveRobotResult, MoveRobotFeedback

class Server:
    def __init__(self):
        self.server = actionlib.SimpleActionServer('move_robot', MoveRobotAction, self.execute, False)
        self.server.start()
        rospy.loginfo('Robot Action server started.')

    def execute(self, goal):
        curr_x = 0.0
        curr_y = 0.0
        
        rate = rospy.Rate(10)
        feedback = MoveRobotFeedback()

        rospy.loginfo("Goal Received: move to " + str(goal.x) + ", " + str(goal.y))

        # logic to simulate movement -> update curr_x and curr_y
        # and also when to break out of loop
        while not rospy.is_shutdown():
            if abs(goal.x - curr_x) <= 0.1 and abs(goal.y - curr_y) <= 0.1:
                break

            if curr_x < goal.x:
                curr_x += 0.1
            elif curr_y > goal.x:
                curr_x -= 0.1

            if curr_y < goal.y:
                curr_y += 0.1
            elif curr_y > goal.y:
                curr_y -= 0.1

            rospy.loginfo("moving.. current position is " + str(curr_x) + ", " + str(curr_y))  

            feedback.curr_x = curr_x
            feedback.curr_y = curr_y
            self.server.publish_feedback(feedback)
            
            rate.sleep()

        result = MoveRobotResult()
        result.result = "Robot reached target " + str(goal.x) + ", " + str(goal.y)
        self.server.set_succeeded(result)
        


rospy.init_node('server')
server = Server()
rospy.spin()


