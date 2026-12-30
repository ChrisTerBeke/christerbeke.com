+++
date = 2023-12-05T08:41:01+01:00
title = "On Requirements"
+++

> This post is the first in a series of five: Question, Delete, Simplify, Accelerate, Automate. Next: [On Subtraction](/posts/on-subtraction/).

When working in growing companies, you'll start to notice that the amount of requirements grows as well.
Often these requirements are fuzzy, and it is unclear who wrote them.
Before you know it, your product has all kinds of complexity from requirements that were never necessary.
How to fix this?

The usual failure is to treat a written requirement as settled because it is written.
A growing list feels like progress. Each item looks small on its own.
Together they add design, testing, support, and explanation that nobody asked the product to carry.
Questioning comes first because a requirement you never needed should not become a feature, a part, or a process you later have to delete.

## Question every requirement

When discussing existing or incoming requirements, decide first if the requirement makes sense at all.
Questions you can ask to determine this include:

- Does it align with common sense?
- Does it add user value to your product or service?
- Does it conflict with other requirements?

If the requirement fails any of these questions, then ignore or refine it.

Common sense is the first check because a requirement can be detailed and still be unreasonable.
User value is the second check because a requirement that helps no user still costs the team that has to keep it.
Conflict is the third check because two requirements can each look fine and still make the product worse when both are kept.

Refining is not the same as accepting the current wording.
If the need is real but the requirement describes one implementation, rewrite it until it says what must be true.
If the need is not real, do not refine it into a smaller version of the same mistake. Ignore it.

The question that failed tells you where to look.
When a requirement fails on common sense, look for the need behind it. If there is one and only the wording is unreasonable, refine it. If nobody can say what the need is, ignore it.
When it fails on user value, ignore it, unless it protects something the product must protect. In that case, rewrite it until it says what that is.
When it conflicts with another requirement, compare the needs behind both. If only one need is real, ignore the other requirement. If both are real, refine the wording until both can be true.
Leaving the conflict in place is the one answer that does not help, because the product then has to carry it.

A requirement that survives these questions still needs a reason to exist.
Write that reason down with the requirement.
When the reason is gone, the requirement can be questioned again.

## Every requirement needs a name

A big problem with requirements is that they start to live their own life in an organization.
After several years it is no longer clear where the requirement came from.
To prevent this, put the name of a person behind every requirement.
Not a department, a team or a role, but a specific person.
When a requirement is challenged, go to this person and have an in-depth discussion with them.
This person is responsible and accountable for the requirement, including its end-of-life.
When this person leaves the organization, their requirements should be handed over to someone else.

A department cannot defend a requirement, and a department cannot retire one.
A role changes. A team is reorganized. The requirement stays, because nobody is named.
Without a name, every challenge becomes a search through old documents, and the easiest answer is to keep the requirement.

The named person is not there to block every question.
They are there so the discussion has an owner.
If they cannot explain why the requirement still matters, that is a reason to ignore or refine it.
If they leave and nobody takes the requirement over, treat that as a missing owner, not as proof that the requirement must stay forever.

The written reason belongs to the named person as well.
They are the one who can say whether it still holds. When it no longer does, the requirement is questioned again.
A handover therefore has to include the reason, not only the text of the requirement.
Someone who receives a requirement without its reason can only repeat it. They cannot defend it, change it, or retire it.

## Minimize the amount of non-functional requirements

Over time, the amount of non-functional requirements grows. These are requirements that do not target end-users of the product or service.
They often cover topics like security, standards, design systems, system architecture, and vendor management.
While these can be great enablers, they can also reduce a team's independence and ability to move fast.
Treat them as recommendations rather than requirements.
If a team sees another tool or way-of-working that fits better with their culture and product, they should be allowed to use it.

These requirements grow because they are written for the organization, not for one product decision.
Each one can be sensible. The failure is the pile.
A team that must follow every standard, every architecture rule, and every vendor choice spends its time complying instead of deciding what the product needs.

A recommendation still carries the reason it exists.
A team can follow it when it fits, and choose another tool or way-of-working when that fits better.
If the recommendation is ignored, the team should be able to say why.
That is different from a hard requirement that no longer has an owner and still blocks the work.

Some non-functional rules do stay requirements.
Look at what is lost when a team does not follow the rule.
If the product would stop protecting something it must protect, such as the safety of its users, their data, or a legal obligation, the rule is a requirement. A better fit with the team's culture does not change that.
If the only thing lost is that one team works differently from another, the rule is a recommendation.
One topic can contain both. That user data must be protected is a requirement. That every team protects it with the same tool is a recommendation, as long as the other tool protects it too.

A non-functional rule that stays a requirement follows the same rules as any other. It has a written reason and the name of a person.
If the name is missing, find an owner. A missing name is not permission to drop the protection.

Question the requirement, name the person who owns it, and keep non-functional rules from becoming a second product.
What remains after that is smaller, and easier to judge when you start removing what is already there.
