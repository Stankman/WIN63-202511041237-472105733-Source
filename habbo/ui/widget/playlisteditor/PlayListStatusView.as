package com.sulake.habbo.ui.widget.playlisteditor
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6112;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowMouseEvent;
   import flash.display.BitmapData;
   
   public class PlayListStatusView
   {
      
      public static const ADD_SONGS:String = "PLSV_ADD_SONGS";
      
      public static const START_PLAYBACK:String = "PLSV_START_PLAYBACK";
      
      public static const NOW_PLAYING:String = "PLSV_NOW_PLAYING";
      
      private var _container:_SafeCls_5986;
      
      private var _SafeStr_7211:_SafeCls_58 = new _SafeCls_58();
      
      private var _SafeStr_6541:PlayListEditorWidget;
      
      private var _SafeStr_6591:String;
      
      public function PlayListStatusView(param1:PlayListEditorWidget, param2:_SafeCls_5986)
      {
         super();
         _container = param2;
         _SafeStr_6541 = param1;
         createWindows();
      }
      
      public function destroy() : void
      {
         for each(var _loc1_ in _SafeStr_7211.getValues())
         {
            _loc1_.destroy();
         }
         _SafeStr_7211 = null;
      }
      
      public function selectView(param1:String) : void
      {
         _container.removeChildAt(0);
         _container.addChildAt(_SafeStr_7211[param1] as _SafeCls_5986,0);
         _SafeStr_6591 = param1;
      }
      
      public function set nowPlayingTrackName(param1:String) : void
      {
         if(_SafeStr_6591 != "PLSV_NOW_PLAYING")
         {
            return;
         }
         var _loc2_:_SafeCls_5986 = _SafeStr_7211[_SafeStr_6591];
         var _loc3_:ITextWindow = _loc2_.getChildByName("now_playing_track_name") as ITextWindow;
         if(_loc3_ != null)
         {
            _loc3_.text = param1;
         }
      }
      
      public function set nowPlayingAuthorName(param1:String) : void
      {
         if(_SafeStr_6591 != "PLSV_NOW_PLAYING")
         {
            return;
         }
         var _loc2_:_SafeCls_5986 = _SafeStr_7211[_SafeStr_6591];
         var _loc3_:ITextWindow = _loc2_.getChildByName("now_playing_author_name") as ITextWindow;
         if(_loc3_ != null)
         {
            _loc3_.text = param1;
         }
      }
      
      public function set addSongsBackgroundImage(param1:BitmapData) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_5986 = _SafeStr_7211["PLSV_ADD_SONGS"];
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:_SafeCls_6139 = _loc2_.getChildByName("background_image") as _SafeCls_6139;
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.bitmap = param1.clone();
         _loc3_.width = param1.width;
         _loc3_.height = param1.height;
      }
      
      private function createWindows() : void
      {
         var _loc3_:_SafeCls_5986 = null;
         var _loc2_:XmlAsset = null;
         _loc2_ = _SafeStr_6541.assets.getAssetByName("playlisteditor_playlist_subwindow_add_songs") as XmlAsset;
         _loc3_ = _SafeStr_6541.windowManager.buildFromXML(_loc2_.content as XML) as _SafeCls_5986;
         if(_loc3_ != null)
         {
            _SafeStr_7211.add("PLSV_ADD_SONGS",_loc3_);
         }
         _loc2_ = _SafeStr_6541.assets.getAssetByName("playlisteditor_playlist_subwindow_play_now") as XmlAsset;
         _loc3_ = _SafeStr_6541.windowManager.buildFromXML(_loc2_.content as XML) as _SafeCls_5986;
         if(_loc3_ != null)
         {
            _SafeStr_7211.add("PLSV_START_PLAYBACK",_loc3_);
            var _loc4_:_SafeCls_5973 = _loc3_.getChildByName("play_now_button") as _SafeCls_5973;
            _loc4_.addEventListener("WME_CLICK",onPlayPauseClicked);
         }
         _loc2_ = _SafeStr_6541.assets.getAssetByName("playlisteditor_playlist_subwindow_nowplaying") as XmlAsset;
         _loc3_ = _SafeStr_6541.windowManager.buildFromXML(_loc2_.content as XML) as _SafeCls_5986;
         if(_loc3_ != null)
         {
            _SafeStr_7211.add("PLSV_NOW_PLAYING",_loc3_);
            var _loc1_:_SafeCls_6112 = _loc3_.getChildByName("button_pause") as _SafeCls_6112;
            null.addEventListener("WME_CLICK",onPlayPauseClicked);
            assignAssetToElement("icon_pause_large",null.getChildByName("pause_image") as _SafeCls_6139);
            assignAssetToElement("jb_icon_disc",_loc3_.getChildByName("song_name_icon_bitmap") as _SafeCls_6139);
            assignAssetToElement("jb_icon_composer",_loc3_.getChildByName("author_name_icon_bitmap") as _SafeCls_6139);
         }
      }
      
      private function assignAssetToElement(param1:String, param2:_SafeCls_6139) : void
      {
         var _loc3_:BitmapData = null;
         var _loc4_:BitmapDataAsset = _SafeStr_6541.assets.getAssetByName(param1) as BitmapDataAsset;
         if(_loc4_ != null)
         {
            if(param2 != null && _loc4_.content != null)
            {
               _loc3_ = _loc4_.content as BitmapData;
               param2.bitmap = _loc3_.clone();
            }
         }
      }
      
      private function onPlayPauseClicked(param1:WindowMouseEvent) : void
      {
         _SafeStr_6541.sendTogglePlayPauseStateMessage();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6112 = "_-B2X"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6591 = "_-R1m"
 * @identifier _SafeStr_7211 = "_-021"
 */
