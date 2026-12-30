using UnityEngine;
using UnityEngine.SceneManagement;

public class TitleManager : MonoBehaviour
{
    // 이동할 게임 Scene의 이름
    // SerializeField를 사용하면 Inspector에서 수정할 수 있다.
    [SerializeField]
    private string gameSceneName = "MainGame";


    // 게임 시작 버튼을 클릭하면 실행되는 함수
    public void StartGame()
    {
        // 이동할 Scene이 등록되어 있는지 확인한다.
        if (!Application.CanStreamedLevelBeLoaded(gameSceneName))
        {
            Debug.LogError(
                "Scene을 불러올 수 없습니다: " + gameSceneName
            );

            return;
        }

        // Console 창에 게임 시작 메시지를 출력한다.
        Debug.Log("게임 시작!");

        // 지정한 메인 게임 Scene으로 이동한다.
        SceneManager.LoadScene(gameSceneName);
    }


    // 게임 종료 버튼을 클릭하면 실행되는 함수
    public void QuitGame()
    {
        // Console 창에 게임 종료 메시지를 출력한다.
        Debug.Log("게임 종료!");

#if UNITY_EDITOR

        // Unity 에디터에서 테스트하는 경우
        // Unity 자체를 종료하지 않고 Play 모드만 종료한다.
        UnityEditor.EditorApplication.isPlaying = false;

#else

        // 빌드된 게임에서 실행하는 경우
        // 게임 프로그램을 종료한다.
        Application.Quit();

#endif
    }
}