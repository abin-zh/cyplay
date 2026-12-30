//导入请求
import http from '@ohos.net.http';
//响应格式
import Response from '../model/Response'

const baseInfo =
  '?X-Emby-Client=Emby%20Web&X-Emby-Device-Name=Google%20Chrome%20Windows&X-Emby-Device-Id=25304609-0bf2-ce11-954e-92ad96242efb&X-Emby-Client-Version=4.8.0.10'

//导出去一个请求函数 使用axios风格请求数据、参数可自行增加
export async function request(url: string, method: http.RequestMethod, data?: object, params?: string): Promise<Response> {
  const BASE_URL = "https://emby2.misakaf.org/emby"
  const accessToken: string | undefined = AppStorage.get("accessToken")
  let xEmbyToken = accessToken != undefined ? '&X-Emby-Token=' + accessToken : ''
  params = params != undefined ? ('&' + params) : ''
  const response: Response = new Response();
  const httpRequest: http.HttpRequest = http.createHttp();
  try {
    const result: http.HttpResponse = await httpRequest.request(BASE_URL + url + baseInfo + xEmbyToken + params, {
      method: method,
      //请求头设置
      header: {
        'Content-Type': 'application/json'
      },

      //携带额外参数
      extraData: JSON.stringify(data),
    });
    if (result.responseCode === 200) {
      let res: Response = JSON.parse(`${result.result}`);
      response.data = res;
    } else {
      response.message = '请求错误';
      response.code = 400;
    }
  } catch {
    response.message = '请求错误';
    response.code = 400;
  } finally {
    httpRequest.destroy();
  }
  return response;
}