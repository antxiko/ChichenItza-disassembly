# Secrets and bugs

## The signature in black on black

The loading screen has something written on it that cannot be seen: ink and paper are both black. It is to the left of the AD logo. Painted yellow, this is what comes out:

![the hidden signature](imagenes/escondido.png)

**"by The Laughin' Kipper for"**, and the logo finishes it off: *for AD*. The word comes up again in the message just below. Who that is, the tape does not say. It is on both sides, and in the other copies we have looked at too.

## WOHO

Type **WOHO** and the game talks to you in English. No clue leads to that word. There is one message in each part.

The first one:

> Congratulations, you have found the secret Kinky Kipper message. Tell your family, friends and neighbors at 11. By the way, have you ever made noise at 4 a.m.? Have you ever played tubular balls? Have you ever danced with the Kinky Kippers in the pale moonlight? Have you ever eaten a noodle omelette? Have you ever had a dream or two? If you have then you surely are Kinky but, are you a Kipper? (or Kiperette?)

The second one:

> Oh, blimey! You've found the second Kinky Kipper message! We're not going back to football anyway so don't ask me what's happens now, just give my regards to Little Frank, awright?

## Jokes

- If you kill yourself walking in the dark: "Maybe you should play La Aventura Original...", their version of the first text adventure.
- **GRABAR ABEJA** (save bee) saves the game to memory. To the game, ABEJA and RAM are the same word.
- **Looking at yourself in the mirror** ends the game.
- The hip flask that Kukulkán gives you at the end, with "all evils and misfortunes" in it, "IS EMPTY!".

## The byte that breaks other copies

This tape is fine, and it can be finished. But **there are copies around that cannot**. A single changed byte, at 0x95F9, stretches a line in the picture of the Temple of the Jaguar until it runs off the screen. When you get there an error comes up and the game starts again. And that is where the jug is, without which there is no chocolate.

One .cas version and one disk version of those we have looked at have it. We have run it with the good byte and with the bad one.

## Bugs

- **The storeroom of part two** announces itself as "Xibalbá", and it is not: you are still in the pyramid.
- **Messages that never come out**: "there is no more gas" and "the club jams the slab, leaving the way open", in part two.
- Two misprints in the texts: "tabacl y mahis", for tobacco and maize, and "arquelología".
- The last file on side two carries a piece of part one that nobody uses.
