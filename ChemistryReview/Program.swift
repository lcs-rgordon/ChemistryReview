import Foundation
import Observation
import SwiftUI

// MODEL
struct ChemistryTerm: Identifiable {
    
    // MARK: Stored properties
    let id = UUID()
    let term: String
    let definition: String
    var isRevealed: Bool = false
}


// VIEW MODEL
@Observable
class ChemistryTermViewModel {

    // MARK: Stored properties
    var terms: [ChemistryTerm] = [
        ChemistryTerm(
            term: "Atom",
            definition: "The smallest unit of an element that retains its chemical properties."
        ),
        ChemistryTerm(
            term: "Isotope",
            definition: "Atoms of the same element that have different numbers of neutrons."
        ),
        ChemistryTerm(
            term: "Mole",
            definition: "An SI unit representing 6.022 × 10²³ particles of a substance."
        ),
        ChemistryTerm(
            term: "Electronegativity",
            definition: "The tendency of an atom to attract shared electrons toward itself in a bond."
        ),
        ChemistryTerm(
            term: "Oxidation",
            definition: "A process in which an atom or ion loses one or more electrons."
        ),
        ChemistryTerm(
            term: "Catalyst",
            definition: "A substance that increases the rate of a reaction without being consumed."
        ),
        ChemistryTerm(
            term: "Enthalpy",
            definition: "The total heat content of a system measured at constant pressure."
        ),
        ChemistryTerm(
            term: "Molarity",
            definition: "A measure of concentration equal to moles of solute per litre of solution."
        ),
        ChemistryTerm(
            term: "Valence Electrons",
            definition: "Electrons occupying the outermost energy level of an atom."
        ),
        ChemistryTerm(
            term: "Le Chatelier's Principle",
            definition: "A system at equilibrium will shift to partially offset any stress applied to it."
        ),
    ]

    // MARK: Functions
    func reveal(termToReveal: ChemistryTerm) {
        for index in terms.indices {
            if terms[index].id == termToReveal.id {
                if terms[index].isRevealed == false {
                    terms[index].isRevealed = true
                } else {
                    terms[index].isRevealed = false
                }
            }
        }
    }

}

// VIEW
struct ContentView: View {

    // MARK: Stored properties
    @State var viewModel = ChemistryTermViewModel()

    // MARK: Computed properties
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 12) {
                    Text("Tap to toggle between each definition or term.")
                        .foregroundStyle(.secondary)
                    ForEach(viewModel.terms) { term in
                        Button {
                            viewModel.reveal(termToReveal: term)
                        } label: {
                            VStack(alignment: .leading, spacing: 6) {
                                if term.isRevealed {
                                    Text(term.term)
                                        .font(.headline)
                                        .foregroundStyle(.white)
                                } else {
                                    Text(term.definition)
                                        .font(.subheadline)
                                        .foregroundStyle(.white)
                                        .multilineTextAlignment(.leading)
                                }
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding()
                            .background(term.isRevealed ? Color.green.mix(with: .black, by: 0.2) : Color.blue.mix(with: .black, by: 0.2))
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Chemistry Review")
        }
    }

}

#Preview {
    ContentView()
}
