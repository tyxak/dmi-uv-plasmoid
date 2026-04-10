import QtQuick
import org.kde.plasma.plasmoid
import org.kde.kirigami as Kirigami

PlasmoidItem {
    width: uvText.implicitWidth + 48
    height: 30

    Text {
        id: uvText
        text: "UV: ..."
        color: Kirigami.Theme.textColor
        font.pixelSize: Kirigami.Theme.defaultFont.pixelSize
        anchors.centerIn: parent
        leftPadding: 16
        rightPadding: 16
    }

    Timer {
        interval: 1800000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: {
            var xhr = new XMLHttpRequest()
            xhr.open("GET", "https://www.dmi.dk/NinJo2DmiDk/ninjo2dmidk?cmd=llj&id=2618425", true)
            xhr.setRequestHeader("User-Agent", "Mozilla/5.0")
            xhr.onreadystatechange = function() {
                if (xhr.readyState === 4) {
                    if (xhr.status === 200) {
                        try {
                            var data = JSON.parse(xhr.responseText)
                            var uv = data.aggData[0].uvRadiation.toFixed(1)
                            uvText.text = "☀ " + uv.replace(".", ",")
                        } catch(e) {
                            uvText.text = "UV: fejl"
                        }
                    } else {
                        uvText.text = "UV: " + xhr.status
                    }
                }
            }
            xhr.send()
        }
    }
}
