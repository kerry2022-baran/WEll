import UIKit
final class SettingsViewController: UIViewController {
    private let names = ["focus mode", "daily reminder", "voice input", "private mode", "general"]
    private var switches: [UISwitch] = []
    override func viewDidLoad() {
        super.viewDidLoad(); view.backgroundColor = UIColor(white: 0.83, alpha: 1)
        let title = makeTextLabel("settings", size: 25, weight: .bold)
        let done = UIButton(type: .system); done.setTitle("done", for: .normal); done.setTitleColor(WellStyle.text, for: .normal); done.addTarget(self, action: #selector(close), for: .touchUpInside)
        let card = GlassCardView(cornerRadius: 22); let rows = UIStackView(); rows.axis = .vertical; rows.translatesAutoresizingMaskIntoConstraints = false; card.contentView.addSubview(rows)
        for (index, name) in names.enumerated() {
            let row = UIStackView(); row.axis = .horizontal; row.alignment = .center
            let label = makeTextLabel(name, size: 14, weight: .medium); let spacer = UIView(); let toggle = UISwitch()
            toggle.onTintColor = UIColor(white: 0.45, alpha: 1); toggle.tintColor = UIColor(white: 0.65, alpha: 1); toggle.thumbTintColor = .white
            toggle.isOn = LocalPreferences.bool(name); toggle.tag = index; toggle.addTarget(self, action: #selector(changed(_:)), for: .valueChanged); switches.append(toggle)
            row.addArrangedSubview(label); row.addArrangedSubview(spacer); row.addArrangedSubview(toggle); row.heightAnchor.constraint(equalToConstant: 46).isActive = true; rows.addArrangedSubview(row)
        }
        NSLayoutConstraint.activate([rows.leadingAnchor.constraint(equalTo: card.contentView.leadingAnchor, constant: 14), rows.trailingAnchor.constraint(equalTo: card.contentView.trailingAnchor, constant: -14), rows.topAnchor.constraint(equalTo: card.contentView.topAnchor, constant: 7), rows.bottomAnchor.constraint(equalTo: card.contentView.bottomAnchor, constant: -7)])
        let note = makeTextLabel("your moments stay on this device", size: 12, color: WellStyle.muted)
        let stack = UIStackView(arrangedSubviews: [card, note]); stack.axis = .vertical; stack.spacing = 12; stack.translatesAutoresizingMaskIntoConstraints = false
        title.translatesAutoresizingMaskIntoConstraints = false; done.translatesAutoresizingMaskIntoConstraints = false; view.addSubview(title); view.addSubview(done); view.addSubview(stack)
        NSLayoutConstraint.activate([title.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20), title.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 12), done.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20), done.centerYAnchor.constraint(equalTo: title.centerYAnchor), stack.topAnchor.constraint(equalTo: title.bottomAnchor, constant: 18), stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 18), stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -18)])
    }
    @objc private func changed(_ sender: UISwitch) {
        LocalPreferences.set(sender.isOn, names[sender.tag])
        UIView.animate(withDuration: 0.15, animations: { sender.transform = CGAffineTransform(scaleX: 1.04, y: 1.04) }) { _ in
            UIView.animate(withDuration: 0.34, delay: 0, usingSpringWithDamping: 0.58, initialSpringVelocity: 0.55, options: .allowUserInteraction, animations: { sender.transform = .identity }, completion: nil)
        }
    }
    @objc private func close() { navigationController?.popViewController(animated: true) }
}
