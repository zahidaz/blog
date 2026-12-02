---
title: "We Think in Parts Now"
date: 2026-12-01
categories: [AI, Engineering]
tags: [ai, llm, software-engineering, architecture, testing, interfaces]
---

I built a backend service with a model doing most of the writing. For a while it went well. Then the project grew to a size where the model lost sight of the whole, and I discovered that I had lost it too.

I could not picture the system and its components well enough to say where the bottlenecks were. When something blocked progress, whether performance, the data model, a library it had chosen, or the design itself, the model would tell me, with complete confidence, that there was no way around it, and I had no basis for disagreeing. There were things in my own project that I did not know existed, because the model had added them unasked: extra endpoints, caching and retry layers, fallbacks that hid errors, configuration nobody needed. My vision of the system and the model's had come apart, and only one of them was written down in code.

## What I could no longer answer

The questions I could not answer were ordinary ones. Is the design the model chose the best available, or would a simpler architecture have done better? If I want to move the system from where it is to somewhere else, what has to move with it? I was being asked to trust results I had no way to judge.

A more capable model would not have helped. Capability raises how much can be built; it does nothing to raise how much a person can hold in their head, and judging a decision, whether technical or commercial, requires holding the relevant part of the system there. Past a certain size, a view of the whole becomes too vague for anyone outside the work to reason about.

## What a passing test means

The tests did not rescue me, because the tests were the model's beliefs. It wrote the code, then wrote down what it believed the code should do, then confirmed that the two agreed. I did not know what it meant for one of those tests to pass or fail.

A test of that kind checks that the code works now, or that code which used to work still does. It cannot tell me whether working code amounts to a working result, which is the thing I care about. That judgement needs someone who knows what the result was supposed to be.

## Thinking in parts

What we do now is different. We don't write code anymore; we think in parts. We divide the system into pieces small enough that one person can reason about each of them through and through. Then we reason about a collection of parts, treating the inside of each as opaque. The test of a part is whether it could be swapped for another without touching the rest.

The engineer can leave the code and the choice of algorithm to the model. What stays with the engineer is knowing why each part is needed and how it should interact with the others: what it accepts, what it returns, what it promises. No decent-sized project fits in one head, so several people each hold a few parts completely, and what they share is the contracts between them.

## Architects and builders

Engineering starts to look like architecture, or like construction more generally, where labour and decisions are clearly separated. The architect lays no bricks and is still answerable for the building. The separation works because everyone knows which choices belong to whom.

Software built with models needs the same clarity. The model supplies the labour. The decisions about what the parts are, what each one is for, and how they meet remain with people, who arrive at them through discovery: the model produces, a person reasons about what it produced and asks for changes, and in the end that person owns the output and understands how it works.

## Understand the contracts

If there is one thing I would pass on, it is this: understand the contracts and interfaces of your system, even if you never read what is behind them. A project past its proof of concept can only be changed by someone who can predict what a change will disturb, and the interfaces are where that prediction is made.

The model will build whatever it is asked to build, and it will build more than it was asked. Keeping your own picture of the system is how you notice when its picture has drifted from yours.
