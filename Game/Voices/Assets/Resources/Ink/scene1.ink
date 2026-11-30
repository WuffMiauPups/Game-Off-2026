// Added for Unity: VAR player_name, "# event: fade_in", "# timer: off", "# input: name".
VAR player_name = "Patient"

-> start

=== start ===

# scene: you wake up inside a padded cell...
# event: fade_in
# timer: off

playerthoughts: Where am I? How did I get here?

description: There is a gray table in front of me with a bottle of pills. I'm strapped to a chair with leather belts.
description: A door to my right. Behind its small barred window I can see two guards...

Head Doctor: Ah, you are awake. The sedative didn't work as long as we had hoped.

(Choice)
* [Paranoid: What? Why am I here? Why am I being sedated?]
    -> Answer1Scene1
* [Narcissistic: Injecting me with this should be a felony.]
    -> Answer1Scene1
* [Anxious: Please! This is a mistake! I'm not supposed to be here!]
    -> Answer1Scene1
* [Yes-Man: Yes, right... a sedative for me. Why did I get that again?]
    -> Answer1Scene1

=== Answer1Scene1 ===

Head Doctor: Well, you are still under its effects, so your current answer is not noted yet.
Old Doctor: It should be, Head Doctor. The effects do not hide the truth.
Young Doctor: The medication can interfere with the prefrontal cortex. I suggest we leave today out of the report.

Head Doctor: Well, Patient, can you state your name? # input: name

Old Doctor: And you confirm that this is your real name?

-> Question2Scene1

=== Question2Scene1 ===

(Choice)
* [Paranoid: No. Why should I tell you my real name?]
    -> Answer2Scene1
* [Narcissistic: Got your ears blocked with shit?]
    -> Answer2Scene1
* [Anxious: I'm not lying! Really!]
    -> Answer2Scene1
* [Yes-Man: Yes! Yes! That is my name!]
    -> Answer2Scene1

=== Answer2Scene1 ===

Young Doctor: Well, EVERY answer you give has an impact on how each of us doctors views you personally. We can all influence the reports. This leads to different outcomes of your procedure here.
Old Doctor: And don't get smart with us! We are not allowed to show reactions, although some of us might struggle, depending on the answer...

Head Doctor: It is crucial that you comply. We are here to help you. And not answering is usually the WORST thing you can do.

Head Doctor: Well, I guess that's it for today. Thank you for cooperating. Tomorrow we will begin the reporting, as well as the medication, depending on your answers.

Old Doctor: (intervenes and reads from the police report) We will find out why you listened to the "Voice" and what it told you.

Young Doctor: Until then, the guards will bring you to your cell.

-> END
