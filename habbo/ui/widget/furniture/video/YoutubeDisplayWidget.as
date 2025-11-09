package com.sulake.habbo.ui.widget.furniture.video
{
   import _SafePkg_1372._SafeCls_2052;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components._SafeCls_6051;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.tracking._SafeCls_4304;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.handler._SafeCls_6189;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.room.object.IRoomObject;
   import flash.display.DisplayObject;
   import flash.display.Loader;
   import flash.display.LoaderInfo;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class YoutubeDisplayWidget extends RoomWidgetBase
   {
      
      private static const _SafeStr_10701:uint = 4291611903;
      
      private static const _SafeStr_10713:uint = 4294967295;
      
      private var _habboTracking:_SafeCls_4304;
      
      private var _SafeStr_2270:Object;
      
      private var _window:_SafeCls_5986;
      
      private var _roomObject:IRoomObject;
      
      private var _SafeStr_6660:_SafeCls_5986;
      
      private var _SafeStr_7789:_SafeCls_5959;
      
      private var _queuedVideoParams:Object;
      
      private var _SafeStr_8205:String;
      
      private var _canControlPlayback:Boolean;
      
      private var _SafeStr_8307:int = -1;
      
      public function YoutubeDisplayWidget(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:_SafeCls_55, param4:_SafeCls_52, param5:_SafeCls_4304)
      {
         super(param1,param2,param3,param4);
         _habboTracking = param5;
         ownHandler.widget = this;
      }
      
      private function get ownHandler() : _SafeCls_6189
      {
         return _SafeStr_6562 as _SafeCls_6189;
      }
      
      override public function get mainWindow() : _SafeCls_5959
      {
         return _window;
      }
      
      public function show(param1:IRoomObject, param2:Boolean) : void
      {
         _roomObject = param1;
         _canControlPlayback = param2;
         createWindow(param2);
         _window.visible = true;
      }
      
      private function createWindow(param1:Boolean) : void
      {
         if(_window != null)
         {
            return;
         }
         _window = windowManager.buildFromXML(XML(assets.getAssetByName("video_viewer_xml").content)) as _SafeCls_5986;
         if(param1)
         {
            _SafeStr_7789 = IItemListWindow(_window.findChildByName("playlists")).removeListItemAt(0);
         }
         else
         {
            _window.findChildByName("right_pane").dispose();
            _window.findChildByName("video_background").width = _window.width - 20;
            _window.findChildByName("video_background").setParamFlag(128);
            _window.width -= 250;
         }
         _window.procedure = windowProcedure;
         _window.center();
      }
      
      private function onPlayerLoaderInit(param1:Event) : void
      {
         var _loc2_:Loader = null;
         if(_window == null)
         {
            return;
         }
         var _loc3_:LoaderInfo = param1.target as LoaderInfo;
         if(_loc3_)
         {
            _loc2_ = _loc3_.loader;
            _SafeCls_6051(_window.findChildByName("video_wrapper")).setDisplayObject(_loc2_);
            _loc2_.content.addEventListener("onReady",onPlayerReady);
            _loc2_.content.addEventListener("onStateChange",onPlayerStateChange);
            _loc2_.content.addEventListener("mouseUp",onVideoMouseEvent);
            _loc2_.content.addEventListener("mouseMove",onVideoMouseEvent);
         }
      }
      
      private function onVideoMouseEvent(param1:MouseEvent) : void
      {
         if(_window != null && _canControlPlayback)
         {
            DisplayObject(param1.target).stage.dispatchEvent(new MouseEvent(param1.type));
            if(_SafeStr_2270 && param1.type == "mouseUp" && _SafeStr_8205 != "")
            {
               if(_SafeStr_2270.getPlayerState() == 1)
               {
                  ownHandler.pauseVideo(_roomObject.getId());
               }
               else if(_SafeStr_2270.getPlayerState() == 2)
               {
                  ownHandler.continueVideo(_roomObject.getId());
               }
            }
         }
      }
      
      private function onPlayerReady(param1:Event) : void
      {
         _SafeStr_2270 = param1.target;
         if(_window != null)
         {
            var _loc2_:_SafeCls_5959 = _window.findChildByName("video_wrapper");
            _SafeStr_2270.setSize(null.width,null.height);
            if(_queuedVideoParams != null)
            {
               loadVideo(_queuedVideoParams);
               _queuedVideoParams = null;
            }
         }
         else
         {
            _SafeStr_2270.destroy();
         }
      }
      
      private function onPlayerStateChange(param1:Event) : void
      {
         _SafeStr_2270 = param1.target;
         if(_window != null)
         {
            switch(_SafeStr_2270.getPlayerState())
            {
               case -1:
               case 1:
                  if(_SafeStr_8307 == 2)
                  {
                     _SafeStr_2270.pauseVideo();
                  }
            }
         }
      }
      
      public function hide(param1:IRoomObject) : void
      {
         if(_roomObject != param1)
         {
            return;
         }
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_7789 != null)
         {
            _SafeStr_7789.dispose();
            _SafeStr_7789 = null;
         }
         if(_SafeStr_2270 != null)
         {
            _SafeStr_2270.destroy();
            _SafeStr_2270 = null;
         }
         if(_SafeStr_8205 != null)
         {
            _habboTracking.trackEventLog("YouTubeTVs",_SafeStr_8205,"video.closed");
         }
         _queuedVideoParams = null;
         _SafeStr_6660 = null;
         _roomObject = null;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         hide(_roomObject);
         _habboTracking = null;
         super.dispose();
      }
      
      private function windowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         switch(param1.type)
         {
            case "WME_CLICK":
               switch(param2.name)
               {
                  case "header_button_close":
                     hide(_roomObject);
                     break;
                  case "playlist_prev":
                     ownHandler.switchToPreviousVideo(_roomObject.getId());
                     break;
                  case "playlist_next":
                     ownHandler.switchToNextVideo(_roomObject.getId());
                     break;
                  default:
                     if(param2 is IRegionWindow)
                     {
                        if(_SafeStr_6660 != null)
                        {
                           _SafeStr_6660.findChildByName("item_background").color = 4294967295;
                        }
                        if(_SafeStr_6660 == param2)
                        {
                           _SafeStr_6660 = null;
                           ownHandler.selectPlaylist(_roomObject.getId(),"");
                        }
                        else
                        {
                           _SafeStr_6660 = param2 as _SafeCls_5986;
                           _SafeStr_6660.findChildByName("item_background").color = 4291611903;
                           ownHandler.selectPlaylist(_roomObject.getId(),_SafeStr_6660.name);
                        }
                        updateButtons();
                     }
               }
               break;
            case "WE_RESIZE":
               loop3:
               switch(param2.name)
               {
                  case "video_viewer":
                     if(_window != null)
                     {
                        var _loc5_:_SafeCls_5959 = _window.findChildByName("right_pane");
                        if(_loc5_ != null)
                        {
                           var _loc6_:int = _window.width - 29;
                           var _loc3_:int = _loc6_ * 0.66;
                           var _loc8_:_SafeCls_5959 = _window.findChildByName("video_background");
                           _loc8_.width = 0;
                           null.x = null.right + 9;
                           null.width = 0 - 0;
                        }
                     }
                     break;
                  case "playlists":
                     var _loc9_:IItemListWindow = param2 as IItemListWindow;
                     if(_loc9_ == null)
                     {
                        break;
                     }
                     var _loc7_:int = 0;
                     while(true)
                     {
                        if(0 >= null.numListItems)
                        {
                           break loop3;
                        }
                        var _loc4_:_SafeCls_5986 = null.getListItemAt(0) as _SafeCls_5986;
                        _loc4_.findChildByName("item_background").width = null.width;
                        null.findChildByName("item_contents").width = null.width;
                        null.findChildByName("item_description").width = null.width - 22;
                        _loc7_++;
                     }
                     break;
                  case "video_wrapper":
                     if(_SafeStr_2270 != null)
                     {
                        _SafeStr_2270.setSize(param2.width,param2.height);
                     }
               }
         }
      }
      
      public function showVideo(param1:int, param2:String, param3:int, param4:int, param5:int) : void
      {
         if(_roomObject == null || _roomObject.getId() != param1)
         {
            return;
         }
         var _loc6_:Object = param3 > 0 || param4 > 0 ? {
            "videoId":param2,
            "startSeconds":param3,
            "endSeconds":param4,
            "suggestedQuality":"large"
         } : {
            "videoId":param2,
            "suggestedQuality":"large"
         };
         if(_SafeStr_2270 != null)
         {
            loadVideo(_loc6_);
            _queuedVideoParams = null;
         }
         else
         {
            _queuedVideoParams = _loc6_;
         }
         _SafeStr_8307 = param5;
      }
      
      public function controlVideo(param1:int, param2:int) : void
      {
         if(_roomObject == null || _roomObject.getId() != param1)
         {
            return;
         }
         if(_window != null)
         {
            if(_SafeStr_2270)
            {
               switch(param2 - 1)
               {
                  case 0:
                     _SafeStr_8307 = 1;
                     _SafeStr_2270.playVideo();
                     break;
                  case 1:
                     _SafeStr_8307 = 2;
                     _SafeStr_2270.pauseVideo();
               }
            }
         }
      }
      
      private function loadVideo(param1:Object) : void
      {
         _SafeStr_8205 = param1.videoId;
         var _loc2_:* = _SafeStr_8205 != "";
         if(_loc2_)
         {
            _SafeStr_2270.loadVideoById(param1);
            _habboTracking.trackEventLog("YouTubeTVs",_SafeStr_8205,"video.started");
         }
         else
         {
            _SafeStr_2270.stopVideo();
         }
         if(_window != null)
         {
            _window.findChildByName("no_videos_label").visible = !_loc2_;
            _window.findChildByName("video_wrapper").visible = _loc2_;
         }
      }
      
      public function populatePlaylists(param1:int, param2:Vector.<_SafeCls_2052>, param3:String) : void
      {
         if(_roomObject == null || _roomObject.getId() != param1 || _window == null || _SafeStr_7789 == null)
         {
            return;
         }
         var _loc6_:IItemListWindow = _window.findChildByName("playlists") as IItemListWindow;
         if(_loc6_ == null)
         {
            return;
         }
         _loc6_.destroyListItems();
         _SafeStr_6660 = null;
         for each(var _loc5_ in param2)
         {
            var _loc4_:_SafeCls_5986 = _SafeStr_7789.clone() as _SafeCls_5986;
            _loc4_.name = _loc5_.playlistId;
            null.findChildByName("item_background").width = _loc6_.width;
            if(_loc5_.playlistId == param3)
            {
               null.findChildByName("item_background").color = 4291611903;
               _SafeStr_6660 = null;
            }
            null.findChildByName("item_contents").width = _loc6_.width;
            null.findChildByName("item_title").caption = _loc5_.title;
            null.findChildByName("item_description").caption = _loc5_.description.replace(/\r/g,"");
            null.findChildByName("item_description").width = _loc6_.width - 22;
            _loc6_.addListItem(null);
         }
         updateButtons();
      }
      
      private function updateButtons() : void
      {
         if(_window == null)
         {
            return;
         }
         if(_SafeStr_6660 != null)
         {
            _window.findChildByName("playlist_prev").enable();
            _window.findChildByName("playlist_next").enable();
         }
         else
         {
            _window.findChildByName("playlist_prev").disable();
            _window.findChildByName("playlist_next").disable();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_2052 = "_-jn"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4304 = "_-SA"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6051 = "_-dD"
 * @identifier _SafeCls_6189 = "_-v1r"
 * @identifier _SafePkg_1372 = "_-N12"
 * @identifier _SafeStr_2270 = "_-22D"
 * @identifier _SafeStr_6562 = "_-61m"
 * @identifier _SafeStr_6660 = "_-jt"
 * @identifier _SafeStr_7789 = "_-KA"
 * @identifier _SafeStr_8205 = "_-D1k"
 * @identifier _SafeStr_8307 = "_-q1Z"
 * @identifier _SafeStr_10701 = "_-h1r"
 * @identifier _SafeStr_10713 = "_-925"
 */
