package com.sulake.habbo.ui.widget.playlisteditor
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IScrollbarWindow;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.sound.ISongInfo;
   import com.sulake.habbo.sound._SafeCls_6240;
   import com.sulake.habbo.sound._SafeCls_6030;
   import com.sulake.habbo.ui.widget.events.RoomWidgetPlayListEditorNowPlayingEvent;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class MainWindowHandler
   {
      
      private static const SHOW_BUY_MORE_MUSIC_DISK_COUNT:int = 6;
      
      private static const MY_MUSIC_SHOW_SCROLLBAR_ITEM_COUNT_LIMIT:int = 9;
      
      private static const PLAYLIST_SHOW_SCROLLBAR_ITEM_COUNT_LIMIT:int = 5;
      
      private var _SafeStr_6541:PlayListEditorWidget;
      
      private var _SafeStr_6891:_SafeCls_6030;
      
      private var _SafeStr_6552:_SafeCls_5986;
      
      private var _SafeStr_8122:_SafeCls_6057;
      
      private var _SafeStr_8177:_SafeCls_6057;
      
      private var _SafeStr_7313:MusicInventoryGridView;
      
      private var _SafeStr_7574:PlayListEditorItemListView;
      
      private var _SafeStr_6895:MusicInventoryStatusView;
      
      private var _SafeStr_7024:PlayListStatusView;
      
      private var _SafeStr_9253:IScrollbarWindow;
      
      private var _SafeStr_9108:IScrollbarWindow;
      
      public function MainWindowHandler(param1:PlayListEditorWidget, param2:_SafeCls_6030)
      {
         super();
         _SafeStr_6541 = param1;
         _SafeStr_6891 = param2;
         var _loc5_:Array = ["title_mymusic","title_playlist","background_preview_playing","background_get_more_music","background_add_songs"];
         for each(var _loc4_ in _loc5_)
         {
            var _loc3_:BitmapData = _SafeStr_6541.getImageGalleryAssetBitmap(_loc4_);
            _SafeStr_6541.retrieveWidgetImage(_loc4_);
         }
         createWindow();
         _SafeStr_7313 = new MusicInventoryGridView(param1,getMusicInventoryGrid(),param2);
         _SafeStr_7574 = new PlayListEditorItemListView(param1,getPlayListEditorItemList());
         _SafeStr_6895 = new MusicInventoryStatusView(param1,getMusicInventoryStatusContainer());
         _SafeStr_7024 = new PlayListStatusView(param1,getPlayListStatusContainer());
         refreshLoadableAsset();
      }
      
      public function get window() : _SafeCls_5959
      {
         return _SafeStr_6552;
      }
      
      public function get musicInventoryView() : MusicInventoryGridView
      {
         return _SafeStr_7313;
      }
      
      public function get playListEditorView() : PlayListEditorItemListView
      {
         return _SafeStr_7574;
      }
      
      public function destroy() : void
      {
         if(_SafeStr_6891)
         {
            _SafeStr_6891.stop(2);
            _SafeStr_6891 = null;
         }
         if(_SafeStr_7313)
         {
            _SafeStr_7313.destroy();
            _SafeStr_7313 = null;
         }
         if(_SafeStr_7574)
         {
            _SafeStr_7574.destroy();
            _SafeStr_7574 = null;
         }
         if(_SafeStr_7024)
         {
            _SafeStr_7024.destroy();
            _SafeStr_7024 = null;
         }
         if(_SafeStr_6895)
         {
            _SafeStr_6895.destroy();
            _SafeStr_6895 = null;
         }
         _SafeStr_6552.destroy();
         _SafeStr_6552 = null;
      }
      
      public function hide() : void
      {
         _SafeStr_6552.visible = false;
         if(_SafeStr_6541 != null)
         {
            _SafeStr_6541.stopUserSong();
         }
      }
      
      public function show() : void
      {
         _SafeStr_6891.requestUserSongDisks();
         var _loc1_:_SafeCls_6240 = _SafeStr_6891.getRoomItemPlaylist();
         if(_loc1_ != null)
         {
            _loc1_.requestPlayList();
            selectPlayListStatusViewByFurniPlayListState();
         }
         _SafeStr_6552.visible = true;
      }
      
      public function refreshLoadableAsset(param1:String = "") : void
      {
         if(param1 == "" || param1 == "title_mymusic")
         {
            assignWindowBitmapByAsset(_SafeStr_8122,"music_inventory_splash_image","title_mymusic");
         }
         if(param1 == "" || param1 == "title_playlist")
         {
            assignWindowBitmapByAsset(_SafeStr_8177,"playlist_editor_splash_image","title_playlist");
         }
         if(param1 == "" || param1 == "background_preview_playing")
         {
            _SafeStr_6895.setPreviewPlayingBackgroundImage(_SafeStr_6541.getImageGalleryAssetBitmap("background_preview_playing"));
         }
         if(param1 == "" || param1 == "background_get_more_music")
         {
            _SafeStr_6895.setGetMoreMusicBackgroundImage(_SafeStr_6541.getImageGalleryAssetBitmap("background_get_more_music"));
         }
         if(param1 == "" || param1 == "background_add_songs")
         {
            _SafeStr_7024.addSongsBackgroundImage = _SafeStr_6541.getImageGalleryAssetBitmap("background_add_songs");
         }
      }
      
      private function assignWindowBitmapByAsset(param1:_SafeCls_5986, param2:String, param3:String) : void
      {
         var _loc5_:_SafeCls_6139 = param1.getChildByName(param2) as _SafeCls_6139;
         if(_loc5_ != null)
         {
            var _loc4_:BitmapData = _SafeStr_6541.getImageGalleryAssetBitmap(param3);
            if(_loc4_ != null)
            {
               _loc5_.bitmap = null;
               _loc5_.width = null.width;
               _loc5_.height = null.height;
            }
         }
      }
      
      private function createWindow() : void
      {
         if(_SafeStr_6541 == null)
         {
            return;
         }
         var _loc2_:XmlAsset = _SafeStr_6541.assets.getAssetByName("playlisteditor_main_window") as XmlAsset;
         _SafeStr_6552 = _SafeStr_6541.windowManager.buildFromXML(_loc2_.content as XML) as _SafeCls_5986;
         if(_SafeStr_6552 == null)
         {
            throw new Error("Failed to construct window from XML!");
         }
         _SafeStr_6552.position = new Point(80,0);
         var _loc3_:_SafeCls_5986 = _SafeStr_6552.getChildByName("content_area") as _SafeCls_5986;
         if(_loc3_ == null)
         {
            throw new Error("Window is missing \'content_area\' element");
         }
         _SafeStr_8122 = _loc3_.getChildByName("my_music_border") as _SafeCls_6057;
         _SafeStr_8177 = _loc3_.getChildByName("playlist_border") as _SafeCls_6057;
         if(_SafeStr_8122 == null)
         {
            throw new Error("Window content area is missing \'my_music_border\' window element");
         }
         if(_SafeStr_8177 == null)
         {
            throw new Error("Window content area is missing \'playlist_border\' window element");
         }
         _SafeStr_9253 = _SafeStr_8122.getChildByName("music_inventory_scrollbar") as IScrollbarWindow;
         _SafeStr_9108 = _SafeStr_8177.getChildByName("playlist_scrollbar") as IScrollbarWindow;
         if(_SafeStr_9253 == null)
         {
            throw new Error("Window content area is missing \'music_inventory_scrollbar\' window element");
         }
         if(_SafeStr_9108 == null)
         {
            throw new Error("Window content area is missing \'playlist_scrollbar\' window element");
         }
         var _loc1_:_SafeCls_5959 = _SafeStr_6552.findChildByTag("close");
         if(_loc1_ != null)
         {
            _loc1_.addEventListener("WME_CLICK",onClose);
         }
      }
      
      private function getMusicInventoryGrid() : IItemGridWindow
      {
         return _SafeStr_8122.getChildByName("music_inventory_itemgrid") as IItemGridWindow;
      }
      
      private function getPlayListEditorItemList() : IItemListWindow
      {
         return _SafeStr_8177.getChildByName("playlist_editor_itemlist") as IItemListWindow;
      }
      
      private function getMusicInventoryStatusContainer() : _SafeCls_5986
      {
         return _SafeStr_8122.getChildByName("preview_play_container") as _SafeCls_5986;
      }
      
      private function getPlayListStatusContainer() : _SafeCls_5986
      {
         return _SafeStr_8177.getChildByName("now_playing_container") as _SafeCls_5986;
      }
      
      private function selectPlayListStatusViewByFurniPlayListState() : void
      {
         var _loc1_:_SafeCls_6240 = _SafeStr_6891.getRoomItemPlaylist();
         if(_loc1_ == null)
         {
            return;
         }
         if(_loc1_.isPlaying)
         {
            _SafeStr_7024.selectView("PLSV_NOW_PLAYING");
         }
         else if(_loc1_.length > 0)
         {
            _SafeStr_7024.selectView("PLSV_START_PLAYBACK");
         }
         else
         {
            _SafeStr_7024.selectView("PLSV_ADD_SONGS");
         }
      }
      
      private function selectMusicStatusViewByMusicState() : void
      {
         if(isPreviewPlaying())
         {
            _SafeStr_6895.show();
            _SafeStr_6895.selectView("MISV_PREVIEW_PLAYING");
         }
         else if(_SafeStr_6891.getSongDiskInventorySize() <= 6)
         {
            _SafeStr_6895.show();
            _SafeStr_6895.selectView("MISV_BUY_MORE");
         }
         else
         {
            _SafeStr_6895.hide();
         }
      }
      
      private function updatePlaylistEditorView() : void
      {
         var _loc4_:int = 0;
         var _loc5_:ISongInfo = null;
         var _loc2_:_SafeCls_6240 = _SafeStr_6891.getRoomItemPlaylist();
         var _loc3_:Array = [];
         var _loc1_:int = -1;
         if(_loc2_ != null)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               _loc5_ = _loc2_.getEntry(_loc4_);
               if(_loc5_ != null)
               {
                  _loc3_.push(_loc5_);
               }
               _loc4_++;
            }
            _loc1_ = _loc2_.playPosition;
         }
         _SafeStr_7574.refresh(_loc3_,_loc1_);
      }
      
      public function onPlayListUpdated() : void
      {
         updatePlaylistEditorView();
         selectPlayListStatusViewByFurniPlayListState();
         var _loc1_:_SafeCls_6240 = _SafeStr_6891.getRoomItemPlaylist();
         if(_loc1_ == null)
         {
            return;
         }
         var _loc2_:int = _loc1_.nowPlayingSongId;
         if(_loc2_ != -1)
         {
            var _loc3_:ISongInfo = _SafeStr_6891.getSongInfo(_loc2_);
            _SafeStr_7024.nowPlayingTrackName = null.name;
            _SafeStr_7024.nowPlayingAuthorName = null.creator;
         }
         _SafeStr_9108.visible = _loc1_.length > 5;
      }
      
      public function onSongDiskInventoryReceived() : void
      {
         _SafeStr_7313.refresh();
         selectMusicStatusViewByMusicState();
         _SafeStr_9253.visible = _SafeStr_7313.itemCount > 9;
      }
      
      public function onNowPlayingChanged(param1:RoomWidgetPlayListEditorNowPlayingEvent) : void
      {
         switch(param1.type)
         {
            case "RWPLENPE_SONG_CHANGED":
               selectPlayListStatusViewByFurniPlayListState();
               _SafeStr_7574.setItemIndexPlaying(param1.position);
               if(param1.id != -1)
               {
                  var _loc3_:ISongInfo = _SafeStr_6891.getSongInfo(param1.id);
                  _SafeStr_7024.nowPlayingTrackName = "";
                  _SafeStr_7024.nowPlayingAuthorName = "";
               }
               break;
            case "RWPLENPE_USER_PLAY_SONG":
               _SafeStr_7313.setPreviewIconToPause();
               var _loc2_:ISongInfo = _SafeStr_6891.getSongInfo(param1.id);
               _SafeStr_6895.songName = "";
               _SafeStr_6895.songName = "";
               _SafeStr_6895.authorName = "";
               selectMusicStatusViewByMusicState();
               break;
            case "RWPLENPW_USER_STOP_SONG":
               _SafeStr_7313.setPreviewIconToPlay();
               selectMusicStatusViewByMusicState();
         }
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         hide();
      }
      
      private function isPreviewPlaying() : Boolean
      {
         return _SafeStr_6891.getSongIdPlayingAtPriority(2) != -1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6030 = "_-xt"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6240 = "_-j1P"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6552 = "_-wO"
 * @identifier _SafeStr_6891 = "_-22Z"
 * @identifier _SafeStr_6895 = "_-I1U"
 * @identifier _SafeStr_7024 = "_-41"
 * @identifier _SafeStr_7313 = "_-L2C"
 * @identifier _SafeStr_7574 = "_-b1k"
 * @identifier _SafeStr_8122 = "_-12S"
 * @identifier _SafeStr_8177 = "_-xb"
 * @identifier _SafeStr_9108 = "_-w1j"
 * @identifier _SafeStr_9253 = "_-61f"
 */
