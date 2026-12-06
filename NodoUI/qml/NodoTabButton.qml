import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.VirtualKeyboard
import NodoSystem 1.1
import NodoCanvas 1.0
TabButton {
    id: control
    width: buttonText.paintedWidth + buttonText.leftPadding + buttonText.rightPadding
    implicitHeight: NodoSystem.nodoItemHeight
    property bool isLogo: false

    property string imagePath: ""
    property int textLeftPadding: 15
    property int textRightPadding: 15

    Image {
        id: img
        source: control.imagePath
        x: 0
        y: (control.height-img.height) /2
        anchors.fill: control
        fillMode: Image.PreserveAspectFit
    }

    background: NodoCanvas {
        width: control.width
        height: control.height
        color: "black"
        borderColor: enabled ? (isLogo ? "black" : (control.checked ? (nodoControl.appTheme ? "#EF0000" : NodoSystem.highlightedColorNightModeOff) : 
                                                    (nodoControl.appTheme ? NodoSystem.buttonBorderColorNightModeOn : NodoSystem.buttonBorderColorNightModeOff))) : NodoSystem.buttonDisabledColor //buttonBorderColor
    }

    contentItem: Text {
        id: buttonText
        width: parent.width
        text: control.text
        font: control.font
        color: enabled ? (control.checked ? (nodoControl.appTheme ? "#EF0000" : NodoSystem.highlightedColorNightModeOff) :
                                 (nodoControl.appTheme ? NodoSystem.textColorNightModeOn : NodoSystem.defaultColorNightModeOff)) : NodoSystem.buttonDisabledColor

        // topPadding: NodoSystem.topMenuTextTopPadding
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        leftPadding: control.textLeftPadding
        rightPadding: control.textRightPadding
        textFormat: Text.PlainText
        fontSizeMode: Text.HorizontalFit
        minimumPointSize: NodoSystem.textFontSize / 2
    }
}

