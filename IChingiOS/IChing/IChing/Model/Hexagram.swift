import Foundation

struct Hexagram: Identifiable, Codable {
    let id: Int
    let title: String
    let quote: String
    
    var imageName: String {
        return "\(id)" // Matches your filenames "1.png", "2.png" etc
    }
}

struct HexagramData {
    static let all: [Hexagram] = [
        Hexagram(id: 1, title: "The Creative", quote: "Heaven moves in strength; thus the sage imitates it."),
        Hexagram(id: 2, title: "The Receptive", quote: "Earth's devotion shapes all things; thus the sage nurtures."),
        Hexagram(id: 3, title: "Difficulty at the Beginning", quote: "The seed struggles but yearns to grow."),
        Hexagram(id: 4, title: "Youthful Folly", quote: "The student stumbles until the soul begins to listen."),
        Hexagram(id: 5, title: "Waiting", quote: "The rain will come in its own time. Prepare, not panic."),
        Hexagram(id: 6, title: "Conflict", quote: "Even truth sharpens into a weapon in the wrong hands."),
        Hexagram(id: 7, title: "The Army", quote: "Discipline gives power to the collective spirit."),
        Hexagram(id: 8, title: "Holding Together", quote: "Unity isn't forced—it's chosen, again and again."),
        Hexagram(id: 9, title: "Taming the Small", quote: "Small forces, well guided, shift great winds."),
        Hexagram(id: 10, title: "Treading", quote: "Walk gently on the backs of tigers."),
        Hexagram(id: 11, title: "Peace", quote: "Heaven and Earth embrace in harmony."),
        Hexagram(id: 12, title: "Standstill", quote: "When nothing moves, wisdom listens."),
        Hexagram(id: 13, title: "Fellowship", quote: "In shared firelight, strangers become kin."),
        Hexagram(id: 14, title: "Possession in Great Measure", quote: "True wealth is what you can give away."),
        Hexagram(id: 15, title: "Modesty", quote: "Bend low, and the wind passes over you."),
        Hexagram(id: 16, title: "Enthusiasm", quote: "Joy is the signal fire of momentum."),
        Hexagram(id: 17, title: "Following", quote: "To lead is to first listen deeply."),
        Hexagram(id: 18, title: "Work on What Has Been Spoiled", quote: "Decay holds the map to rebirth."),
        Hexagram(id: 19, title: "Approach", quote: "The path opens when the heart softens."),
        Hexagram(id: 20, title: "Contemplation", quote: "Clarity comes when we stop trying to see."),
        Hexagram(id: 21, title: "Biting Through", quote: "Truth cuts clean when hesitation is removed."),
        Hexagram(id: 22, title: "Grace", quote: "Even firelight dances in stillness."),
        Hexagram(id: 23, title: "Splitting Apart", quote: "Some structures must fall before the soul can rise."),
        Hexagram(id: 24, title: "Return", quote: "The path circles home after wandering the dark."),
        Hexagram(id: 25, title: "Innocence", quote: "Purity acts without agenda."),
        Hexagram(id: 26, title: "Taming the Great", quote: "Great strength requires even greater restraint."),
        Hexagram(id: 27, title: "Nourishment", quote: "We are shaped by what feeds us—body and spirit."),
        Hexagram(id: 28, title: "Great Preponderance", quote: "Too much weight demands a new form."),
        Hexagram(id: 29, title: "The Abysmal", quote: "The only way out is through. Twice."),
        Hexagram(id: 30, title: "The Clinging", quote: "Fire depends on what it clings to."),
        Hexagram(id: 31, title: "Influence", quote: "What touches the heart changes the world."),
        Hexagram(id: 32, title: "Duration", quote: "Consistency turns potential into power."),
        Hexagram(id: 33, title: "Retreat", quote: "Step back not to surrender, but to strengthen."),
        Hexagram(id: 34, title: "Great Power", quote: "Force without wisdom becomes destruction."),
        Hexagram(id: 35, title: "Progress", quote: "The sun rises regardless of the clouds."),
        Hexagram(id: 36, title: "Darkening of the Light", quote: "Hide your light when the world is not ready."),
        Hexagram(id: 37, title: "The Family", quote: "Foundations are formed in the unseen rituals."),
        Hexagram(id: 38, title: "Opposition", quote: "Even contrast reveals the whole."),
        Hexagram(id: 39, title: "Obstruction", quote: "Every obstacle is an invitation to evolve."),
        Hexagram(id: 40, title: "Deliverance", quote: "Release comes when resistance ends."),
        Hexagram(id: 41, title: "Decrease", quote: "To let go is to make room."),
        Hexagram(id: 42, title: "Increase", quote: "What is given grows tenfold."),
        Hexagram(id: 43, title: "Breakthrough", quote: "Truth rises. Silence breaks. The flood comes."),
        Hexagram(id: 44, title: "Coming to Meet", quote: "When power is subtle, danger hides behind charm."),
        Hexagram(id: 45, title: "Gathering Together", quote: "The circle strengthens when purpose is shared."),
        Hexagram(id: 46, title: "Pushing Upward", quote: "Even the seed beneath stone reaches for the sun."),
        Hexagram(id: 47, title: "Oppression", quote: "Pressure reveals the hidden shape of the soul."),
        Hexagram(id: 48, title: "The Well", quote: "Return to the source, again and again."),
        Hexagram(id: 49, title: "Revolution", quote: "Change erupts when truth can no longer wait."),
        Hexagram(id: 50, title: "The Cauldron", quote: "Transformation brews beneath still surfaces."),
        Hexagram(id: 51, title: "The Arousing", quote: "Shock awakens those who have drifted."),
        Hexagram(id: 52, title: "Keeping Still", quote: "Stillness reveals the heartbeat beneath chaos."),
        Hexagram(id: 53, title: "Development", quote: "Step by step, the mountain is climbed."),
        Hexagram(id: 54, title: "The Marrying Maiden", quote: "Roles chosen under pressure may bind or break."),
        Hexagram(id: 55, title: "Abundance", quote: "The light peaks before the storm returns."),
        Hexagram(id: 56, title: "The Wanderer", quote: "Home is carried within the soul."),
        Hexagram(id: 57, title: "The Gentle Wind", quote: "Subtle influence shapes the strongest stone."),
        Hexagram(id: 58, title: "The Joyous", quote: "True joy is a shared echo, not a solo song."),
        Hexagram(id: 59, title: "Dispersion", quote: "What scatters may reveal the hidden structure."),
        Hexagram(id: 60, title: "Limitation", quote: "Boundaries give shape to freedom."),
        Hexagram(id: 61, title: "Inner Truth", quote: "When the heart speaks, the noise dissolves."),
        Hexagram(id: 62, title: "Preponderance of the Small", quote: "Tiny wings can still shake the sky."),
        Hexagram(id: 63, title: "After Completion", quote: "The work is done—but vigilance must remain."),
        Hexagram(id: 64, title: "Before Completion", quote: "The final step is always the most fragile.")
    ]
}
