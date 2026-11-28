ObjC.import('Foundation')

$.NSBundle.bundleWithPath('/System/Library/PrivateFrameworks/MediaRemote.framework/').load

const Request = $.NSClassFromString('MRNowPlayingRequest')
const client = Request.localNowPlayingPlayerPath.client
const item = Request.localNowPlayingItem

let out = ''

if (!client.isNil() && Request.localIsPlaying && !item.isNil()) {
  const info = item.nowPlayingInfo
  const artist = ObjC.unwrap(info.valueForKey('kMRMediaRemoteNowPlayingInfoArtist'))
  const title = ObjC.unwrap(info.valueForKey('kMRMediaRemoteNowPlayingInfoTitle'))

  out = '♫ ' + artist + ' - ' + title
}

out
