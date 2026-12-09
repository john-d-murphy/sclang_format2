(
// wrap long parameter lists: filled, continuation as deep as the body

// fits: unchanged
f = { |a, b = 2| a + b };

// too wide: filled
SynthDef(\wide, { |out = 0, monomidi = 72, channel = 0, vol = 1, gate = 1, fadein = 0, cutoff = 0.05, curve = 3, groupvol = 1|
    Out.ar(out, SinOsc.ar(monomidi.midicps) * vol)
}).add;

// rest argument and missing commas
g = { |aaaaaaaaaaaaaaaaaaaa bbbbbbbbbbbbbbbbbbbbb ccccccccccccccccccccccc ...rest| rest };

// arg list converted to pipes, then filled
h = { arg firstParameter = 1, secondParameter = 2, thirdParameter = 3, fourthParameter = 4; firstParameter };
)
