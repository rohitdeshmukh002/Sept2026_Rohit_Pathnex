import { useState } from "react";

function App() {
    const [message, setMessage] = useState("Click the button to contact backend");

    const getMessage = async () => {
        try {
            const response = await fetch("/api/message");
            const data = await response.json();
            setMessage(data.message);
        } catch (error) {
            setMessage("Backend connection failed!");
        }
    };

    return (
        <div style={{ textAlign: "center", marginTop: "100px" }}>
            <h1>Docker Compose Practice</h1>
            <h2>Frontend: React</h2>
            <button onClick={getMessage}>Call Backend</button>
            <p>{message}</p>
        </div>
    );
}

export default App;