# Drawing App

## Student Information

Name: Patricia Lee

UW netid: patlee08

CSE netid (if any): patlee08

email: patlee08@cs.washington.edu

## Resources Used

Cite anything (website or other resource) or anyone that assisted you in creating your solution to this assignment.

Remember to include all online resources (other than information learned in lecture or section and android documentation) such as Stack Overflow, other blogs, students in this class, or TAs and instructors who helped you during Office Hours. If you did not use any such resources, please state so explicitly.

Answer here: I also used the SpiderWebber project from lecture for drawing_paint.dart, where we had to implement the behaviors of the different drawing tools.

- https://api.flutter.dev/flutter/material/Icons-class.html
- https://api.flutter.dev/flutter/material/AppBar-class.html
- https://api.flutter.dev/flutter/material/IconButton-class.html
- https://dart.dev/guides/language/sound-problems#the-covariant-keyword

## Reflection Prompts

### New Learnings

What new tools, techniques, or other skills did you learn while doing this assignment?

How do you think you might use what you learned in the future?

Were the examples and explanations from lecture helpful? How could they be improved in the future to assist with this assignment?

Answer here: 
I learned how to implement drawing tools, which is useful since it also taught me how to create canvases and drawings. I also find implementing undo and redo interesting since I had never thought about it and had always taken it for granted. I do want to try creating my own drawing app, since I find it to be challenging and I feel like I can improve my understanding of Flutter with it. I also liked the slider in the lecture. I think it is interesting and I am curious to see its implementation. I think that our past assignments, the spiderWebber app we did in lecture, and the time-travel slides were really helpful to me in doing this assignment. 

## Challenges

What was hard about doing this assignment?
What did you learn from working through those challenges?

Answer here: 
In this assignment, I find it harder because it was intimidating. It seemed more empty than the past assignments and there were 7 parts to it. So, it was quite hard for me to start since I kept putting it off. However, as I progressed, I realized that most of TODOs are just documenting the existing methods which was quite simple. A lot of the methods that I had to implement were also already pre-filled and I can use a similar template to finish the implementation. So, I learned that I shouldn't judge and even if I didn't get a perfect score, I can take pride in the fact that I did all I could.

### Mistakes

What is one mistake that you made or misunderstanding that you had while you were completing this assignment?

What is something that you learned or will change in the future as a result of this mistake or misunderstanding?

Answer here: 
One mistake I had was understanding the oval drawing tool. I did it when I was tired so I forgot that I could use drawOval, and so I used drawLine. I spent a few hours trying to find out how to make the line oval/circular, and I thought I had to do something similar to the stroke drawing tool, where I connect two close coordinate points with lines and just build it until it became a circle. Finally, I took a rest because I was too tired and when I attempted it again when I woke up, I realized my mistake and used drawOval. Because of it, I learned now to give myself a break and not rush through things.

### Meta

How much time (in minutes or hours of active work) did you spend working on this assignment?

Answer: 9 hours.

What parts took the longest?

Answer: draw_area, palette, and drawing_painter. In palette, my icon buttons are not getting selected, so I am confused and I spent like an hour trying to figure it out. Drawing painter was a confusing for me because I had to figure out how each drawing tool would behave and how to make it follow that behavior. In draw_area, I am confused as to how I should create a list of offsets for the stroke drawing tool. I am stuck there.

Resubmission: It turns out that my app didn't work because I didn't pass in an action in the IconButton in palette. I thought I didn't need it since I wrapped the IconButton in Inkwell and I already added an action in the Inkwell's onPressed, but I guess I needed to add it in both.

What could we do to make this assignment better in the future?

Answer: I think giving the students a bit more grace, since there is a TA strike and giving a bit more detail in the specs would really help. I feel like for some of the questions, I had to guess what I am supposed to be doing.

### Covariant

TODO(required): In your own words, in the README, explain what the covariant keyword means, why this @override is legal, and what the logic behind this implementation is. 

Answer: The covariant word allows us to use a parameter's subtype instead of the type. It removes the static error, and instead checks for an invalid argument type. We are doing a different type of implementation rather than the usual one, which is why the @override is legal. shouldRepaint is called when the framework is rebuilt (when the provider notifies listeners). It checks whether or not the current drawing is the same as the previous one and if it is the same, it can use the same drawing. If not, it has to repaint.