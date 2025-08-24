**Vererbungspfad**  
- `BasicNPC_Inherit.gd` – Basis mit `base_action()`  
- `SpecialNPC_Inherit.gd` – erbt von `BasicNPC_Inherit` und ergänzt `special_action()`  

**Kompositionspfad**  
- `BaseAction.gd` – Komponente für die Basis-Aktion  
- `SpecialAction.gd` – Komponente für die Spezial-Aktion  
- `BasicNPC_Composition.tscn` – Node mit Kind `BaseAction`  
- `SpecialNPC_Composition.tscn` – Node mit Kindern `BaseAction` + `SpecialAction`  

---

## ⚙️ Godot-Version

- **Godot 4.4**

---

## ▶️ Einrichtung & Start

1. Repo in **Godot 4.4** öffnen.  
2. Prüfe **Project → Project Settings → Input Map**:
   - `action` → z. B. Taste **E**  
   - `special_action` → z. B. Taste **Q**  
3. `main.tscn` starten (oder eine der vier Beispiel-Szenen direkt).  
4. In der Laufzeit die Tasten drücken und die **Konsole/Output** beobachten:
   - `This is a basic action.`  
   - `This is a special action.`  

---

## 🛠 Wie es funktioniert

### Inheritance-Variante
- `BasicNPC_Inherit` lauscht auf `action` und ruft `base_action()`.  
- `SpecialNPC_Inherit` erbt die Basis und ergänzt Abfrage auf `special_action` → `special_action()`.  

**Vorteile:** schneller Aufbau, klare Weitergabe gemeinsamer Logik.  
**Nachteile:** wächst die Feature-Matrix, werden Hierarchien starr; Mehrfachvererbung gibt es nicht, Workarounds häufen sich.  

### Composition-Variante
- `BaseAction` kümmert sich ausschließlich um die Basis-Aktion.  
- `SpecialAction` kümmert sich ausschließlich um die Spezial-Aktion.  
- Ein NPC „bekommt“ Fähigkeiten, indem man ihm die passenden **Komponenten-Nodes** als Kinder gibt.  

**Vorteile:** sehr flexibel, Features sind wiederverwendbare Bausteine.  
**Nachteile:** etwas mehr Verdrahtung/Organisation; Verantwortung verteilt sich über mehrere Scripts.  

---

## ⚠️ Bekannte Stolpersteine

- In GDScript ist `print()` korrekt – **`prints()`** existiert nicht.  
- Super-Aufruf: In Godot 4 ruft man die Basismethode mit **`super._process(delta)`**, nicht mit `super(delta)`.  
- Achte darauf, nicht beides doppelt zu machen (z. B. Inputs mehrfach prüfen).  

---

## 📜 Lizenz

**MIT** – nutze, lerne, baue darauf auf.

---

## 🙌 Dank & Quellen

Dieses Projekt entstand im Rahmen eines Praxissemesters als Lehrbeispiel.  
Stichworte: *Composition over Inheritance*, *Godot 4*, *GDScript*, *NPC Architecture*.
