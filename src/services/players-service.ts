import * as HttpResponse from "../utils/http-helper";

export const getPlayerService = async () => {
  const data = { player: "ronaldo" };
  let response = null;

  if (data) {
    response = await HttpResponse.ok(data);
  } else {
    response = await HttpResponse.noContent();
  }

  return response;
};
