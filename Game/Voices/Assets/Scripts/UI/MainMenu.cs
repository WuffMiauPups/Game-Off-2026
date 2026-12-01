using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.SceneManagement;
using UnityEngine.UI;
using Voices.Audio;

namespace Voices.UI
{
    // Title screen: start the game, options (volume, display), quit.
    // The texts live in the MainMenu scene and can be edited in the Inspector.
    public class MainMenu : MonoBehaviour
    {
        public string firstScene = "Session";
        public Button startButton;
        public Button optionsButton;
        public Button quitButton;

        [Header("Options (the panel has an OptionsPanel component)")]
        public GameObject mainPanel;
        public GameObject optionsPanel;

        [Header("Music")]
        [Tooltip("Fades out when the game starts, while the game's music fades in.")]
        public VolumeChannel menuMusic;
        public float musicCrossfadeSeconds = 4f;

        OptionsPanel options;

        void Awake()
        {
            startButton.onClick.AddListener(StartGame);
            quitButton.onClick.AddListener(Quit);
#if UNITY_WEBGL
            // A browser tab cannot be closed by the game, so there is nothing to quit to.
            quitButton.gameObject.SetActive(false);
#endif
            optionsButton.onClick.AddListener(() => ShowOptions(true));
            options = optionsPanel.GetComponent<OptionsPanel>();
            options.onBack = () => ShowOptions(false);
            ShowOptions(false);
        }

        void ShowOptions(bool show)
        {
            mainPanel.SetActive(!show);
            optionsPanel.SetActive(show);
            DefaultSelection().Select();
        }

        Selectable DefaultSelection() => optionsPanel.activeSelf ? options.musicSlider : startButton;

        // Something must always be selected, otherwise no button lights up and the keyboard does nothing.
        // The selection is lost e.g. by a click on the background, or set too early before the EventSystem exists.
        void Update()
        {
            if (ContentWarningScreen.IsShowing) return;
            var es = EventSystem.current;
            if (es && !es.currentSelectedGameObject) DefaultSelection().Select();
        }

        public void StartGame()
        {
            if (menuMusic) menuMusic.FadeOutAndDestroy(musicCrossfadeSeconds);
            VolumeChannel.FadeInNextMusic(musicCrossfadeSeconds);
            Voices.Core.SessionController.NewGame();
            SceneManager.LoadScene(firstScene);
        }

        public void Quit()
        {
#if UNITY_EDITOR
            UnityEditor.EditorApplication.isPlaying = false;
#else
            Application.Quit();
#endif
        }
    }
}
