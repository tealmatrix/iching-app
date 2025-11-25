// I Ching Hexagram Data
const HEXAGRAM_DATA = [
    { index: 1, title: "The Creative", quote: "Heaven moves in strength; thus the sage imitates it." },
    { index: 2, title: "The Receptive", quote: "Earth's devotion shapes all things; thus the sage nurtures." },
    { index: 3, title: "Difficulty at the Beginning", quote: "The seed struggles but yearns to grow." },
    { index: 4, title: "Youthful Folly", quote: "The student stumbles until the soul begins to listen." },
    { index: 5, title: "Waiting", quote: "The rain will come in its own time. Prepare, not panic." },
    { index: 6, title: "Conflict", quote: "Even truth sharpens into a weapon in the wrong hands." },
    { index: 7, title: "The Army", quote: "Discipline gives power to the collective spirit." },
    { index: 8, title: "Holding Together", quote: "Unity isn't forced—it's chosen, again and again." },
    { index: 9, title: "Taming the Small", quote: "Small forces, well guided, shift great winds." },
    { index: 10, title: "Treading", quote: "Walk gently on the backs of tigers." },
    { index: 11, title: "Peace", quote: "Heaven and Earth embrace in harmony." },
    { index: 12, title: "Standstill", quote: "When nothing moves, wisdom listens." },
    { index: 13, title: "Fellowship", quote: "In shared firelight, strangers become kin." },
    { index: 14, title: "Possession in Great Measure", quote: "True wealth is what you can give away." },
    { index: 15, title: "Modesty", quote: "Bend low, and the wind passes over you." },
    { index: 16, title: "Enthusiasm", quote: "Joy is the signal fire of momentum." },
    { index: 17, title: "Following", quote: "To lead is to first listen deeply." },
    { index: 18, title: "Work on What Has Been Spoiled", quote: "Decay holds the map to rebirth." },
    { index: 19, title: "Approach", quote: "The path opens when the heart softens." },
    { index: 20, title: "Contemplation", quote: "Clarity comes when we stop trying to see." },
    { index: 21, title: "Biting Through", quote: "Truth cuts clean when hesitation is removed." },
    { index: 22, title: "Grace", quote: "Even firelight dances in stillness." },
    { index: 23, title: "Splitting Apart", quote: "Some structures must fall before the soul can rise." },
    { index: 24, title: "Return", quote: "The path circles home after wandering the dark." },
    { index: 25, title: "Innocence", quote: "Purity acts without agenda." },
    { index: 26, title: "Taming the Great", quote: "Great strength requires even greater restraint." },
    { index: 27, title: "Nourishment", quote: "We are shaped by what feeds us—body and spirit." },
    { index: 28, title: "Great Preponderance", quote: "Too much weight demands a new form." },
    { index: 29, title: "The Abysmal", quote: "The only way out is through. Twice." },
    { index: 30, title: "The Clinging", quote: "Fire depends on what it clings to." },
    { index: 31, title: "Influence", quote: "What touches the heart changes the world." },
    { index: 32, title: "Duration", quote: "Consistency turns potential into power." },
    { index: 33, title: "Retreat", quote: "Step back not to surrender, but to strengthen." },
    { index: 34, title: "Great Power", quote: "Force without wisdom becomes destruction." },
    { index: 35, title: "Progress", quote: "The sun rises regardless of the clouds." },
    { index: 36, title: "Darkening of the Light", quote: "Hide your light when the world is not ready." },
    { index: 37, title: "The Family", quote: "Foundations are formed in the unseen rituals." },
    { index: 38, title: "Opposition", quote: "Even contrast reveals the whole." },
    { index: 39, title: "Obstruction", quote: "Every obstacle is an invitation to evolve." },
    { index: 40, title: "Deliverance", quote: "Release comes when resistance ends." },
    { index: 41, title: "Decrease", quote: "To let go is to make room." },
    { index: 42, title: "Increase", quote: "What is given grows tenfold." },
    { index: 43, title: "Breakthrough", quote: "Truth rises. Silence breaks. The flood comes." },
    { index: 44, title: "Coming to Meet", quote: "When power is subtle, danger hides behind charm." },
    { index: 45, title: "Gathering Together", quote: "The circle strengthens when purpose is shared." },
    { index: 46, title: "Pushing Upward", quote: "Even the seed beneath stone reaches for the sun." },
    { index: 47, title: "Oppression", quote: "Pressure reveals the hidden shape of the soul." },
    { index: 48, title: "The Well", quote: "Return to the source, again and again." },
    { index: 49, title: "Revolution", quote: "Change erupts when truth can no longer wait." },
    { index: 50, title: "The Cauldron", quote: "Transformation brews beneath still surfaces." },
    { index: 51, title: "The Arousing", quote: "Shock awakens those who have drifted." },
    { index: 52, title: "Keeping Still", quote: "Stillness reveals the heartbeat beneath chaos." },
    { index: 53, title: "Development", quote: "Step by step, the mountain is climbed." },
    { index: 54, title: "The Marrying Maiden", quote: "Roles chosen under pressure may bind or break." },
    { index: 55, title: "Abundance", quote: "The light peaks before the storm returns." },
    { index: 56, title: "The Wanderer", quote: "Home is carried within the soul." },
    { index: 57, title: "The Gentle Wind", quote: "Subtle influence shapes the strongest stone." },
    { index: 58, title: "The Joyous", quote: "True joy is a shared echo, not a solo song." },
    { index: 59, title: "Dispersion", quote: "What scatters may reveal the hidden structure." },
    { index: 60, title: "Limitation", quote: "Boundaries give shape to freedom." },
    { index: 61, title: "Inner Truth", quote: "When the heart speaks, the noise dissolves." },
    { index: 62, title: "Preponderance of the Small", quote: "Tiny wings can still shake the sky." },
    { index: 63, title: "After Completion", quote: "The work is done—but vigilance must remain." },
    { index: 64, title: "Before Completion", quote: "The final step is always the most fragile." }
];

// Helper function to get hexagram data by index
function getHexagramData(index) {
    return HEXAGRAM_DATA.find(h => h.index === index);
}

// Helper function to get hexagram image path
function getHexagramImagePath(index) {
    if (index < 1 || index > 64) return null;
    return `hexagrams/${index}.png`;
}
