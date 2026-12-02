---
title: "In Parts We Think"
description: "On building complex systems when you no longer write the code."
date: 2026-12-01
image:
  path: /assets/img/posts/in-parts-we-think.png
  alt: "In Parts We Think: connected parts around a single highlighted one"
categories: [AI, Engineering]
tags: [ai, llm, software-engineering, architecture, testing, interfaces]
---

We no longer write the code. A model writes it, quickly and in quantity, and for a while that feels as though the whole job has become easier.

I learned otherwise on a backend service. The project grew to a size where the model lost sight of the whole, and I discovered that I had lost it too. I could not picture the components well enough to say where the bottlenecks were. When something blocked progress, whether performance, the data model, a library it had chosen, or the design itself, the model told me with complete confidence that there was no way around it, and I had no basis for disagreeing.

There were things in my own project that I did not know existed, because the model had added them unasked: extra endpoints, caching and retry layers, fallbacks that hid errors, configuration nobody needed. My vision of the system and the model's had come apart, and only one of them was written down in code.

## Working code, working result

Writing code used to be how an engineer came to understand a system. Take the writing away and the understanding goes with it, unless something replaces it. Without it I could not answer ordinary questions. Was the model's design the best available, or would a simpler architecture have done better? If I wanted to move the system somewhere else, what had to move with it?

The tests did not help, because the tests were the model's beliefs. It wrote the code, wrote down what it believed the code should do, and confirmed that the two agreed. A test of that kind shows that the code works, or that code which used to work still does. Whether working code amounts to a working result is a separate question, and only someone who knows what the result was supposed to be can answer it.

A more capable model leaves this problem where it is. Capability raises how much can be built; it does nothing to raise how much a person can hold in their head.

## In parts

So we changed where the thinking happens. We divide the system into parts, and we think in those.

A part is small enough that one person can reason about it through and through: why it exists, what it accepts, what it returns, what it promises. The test we use is whether it could be swapped for another without touching the rest. If it can, its boundary is real. If swapping it would disturb its neighbours, it is still tangled into them and has to be cut again.

Once the parts are sound, we reason about collections of them, and the inside of each becomes opaque. To think about the system I need each part's contract and nothing more of it. The model can write and rewrite the inside as often as it likes, and choose whatever algorithm it likes, so long as the contract holds.

## How the parts are found

The parts are found through discovery. The model produces something, a person reasons about what it produced and asks for changes, and the boundaries become clear over several rounds. What matters is where that loop ends: with a person who owns the output and understands how it works.

No decent-sized system fits in one head, so the ownership is shared. Each of us holds a few parts completely, and what we hold in common is the contracts between them. It is close to how buildings get made, where labour and decisions are clearly separated and the architect, who lays no bricks, is still answerable for the structure. The model supplies the labour. The decisions about what the parts are and how they meet stay with us.

## Where the thinking went

The thinking that used to happen in code now happens in parts and in the contracts between them. If I could pass on one habit, it would be to understand the contracts and interfaces of your system even if you never read what is behind them, because that is where you predict what a change will disturb.

The model will build whatever it is asked to build, and more than it was asked. Keeping our own picture of the system, part by part, is how we notice when its picture has drifted from ours.
