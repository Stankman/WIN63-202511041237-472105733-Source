package com.sulake.habbo.ui.widget.playlisteditor
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6112;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.core.window.components._SafeCls_6139;
   import flash.display.BitmapData;
   import flash.geom.ColorTransform;
   
   public class MusicInventoryGridItem
   {
      
      public static const _SafeStr_10669:int = 0;
      
      public static const _SafeStr_10373:int = 1;
      
      public static const BUTTON_STATE_DOWNLOAD:int = 2;
      
      private static const BG_COLOR_SELECTED:uint = 14612159;
      
      private static const BG_COLOR_UNSELECTED:uint = 15856113;
      
      private var _SafeStr_6541:PlayListEditorWidget;
      
      private var _window:_SafeCls_5986 = null;
      
      private var _SafeStr_9612:int;
      
      private var _SafeStr_2600:int;
      
      private var _SafeStr_9974:_SafeCls_6112 = null;
      
      private var _SafeStr_9552:int;
      
      public function MusicInventoryGridItem(param1:PlayListEditorWidget, param2:int, param3:int, param4:String, param5:ColorTransform)
      {
         super();
         _SafeStr_6541 = param1;
         _SafeStr_9612 = param2;
         _SafeStr_2600 = param3;
         createWindow();
         deselect();
         if(param4 != null && param5 != null)
         {
            trackName = param4;
            diskColor = param5;
         }
      }
      
      public function get window() : _SafeCls_5959
      {
         return _window as _SafeCls_5959;
      }
      
      public function get diskId() : int
      {
         return _SafeStr_9612;
      }
      
      public function get songId() : int
      {
         return _SafeStr_2600;
      }
      
      public function get toPlayListButton() : _SafeCls_6112
      {
         return _SafeStr_9974;
      }
      
      public function get playButtonState() : int
      {
         return _SafeStr_9552;
      }
      
      public function update(param1:int, param2:String, param3:ColorTransform) : void
      {
         if(param1 == _SafeStr_2600)
         {
            trackName = param2;
            diskColor = param3;
         }
      }
      
      public function destroy() : void
      {
         if(_window)
         {
            _window.destroy();
         }
      }
      
      private function createWindow() : void
      {
         if(_SafeStr_6541 == null)
         {
            return;
         }
         var _loc2_:XmlAsset = _SafeStr_6541.assets.getAssetByName("playlisteditor_music_inventory_item") as XmlAsset;
         _window = _SafeStr_6541.windowManager.buildFromXML(_loc2_.content as XML) as _SafeCls_5986;
         if(_window == null)
         {
            throw new Error("Failed to construct window from XML!");
         }
         var _loc1_:_SafeCls_5986 = _window.getChildByName("action_buttons") as _SafeCls_5986;
         if(_loc1_ != null)
         {
            _SafeStr_9974 = _loc1_.getChildByName("button_to_playlist") as _SafeCls_6112;
         }
         assignAssetByNameToElement("title_fader",_window.getChildByName("title_fader_bitmap") as _SafeCls_6139);
         var _loc3_:BitmapDataAsset = _SafeStr_6541.assets.getAssetByName("icon_arrow") as BitmapDataAsset;
         this.playButtonState = 0;
      }
      
      public function select() : void
      {
         var _loc2_:_SafeCls_6057 = _window.getChildByName("background") as _SafeCls_6057;
         if(_loc2_ != null)
         {
            _loc2_.color = 14612159;
         }
         var _loc3_:_SafeCls_5986 = _window.getChildByName("action_buttons") as _SafeCls_5986;
         if(_loc3_ != null)
         {
            _loc3_.visible = true;
         }
         var _loc1_:_SafeCls_6057 = _window.getChildByName("selected") as _SafeCls_6057;
         if(_loc1_ != null)
         {
            _loc1_.visible = true;
         }
      }
      
      public function deselect() : void
      {
         var _loc2_:_SafeCls_6057 = _window.getChildByName("background") as _SafeCls_6057;
         if(_loc2_ != null)
         {
            _loc2_.color = 15856113;
         }
         var _loc3_:_SafeCls_5986 = _window.getChildByName("action_buttons") as _SafeCls_5986;
         if(_loc3_ != null)
         {
            _loc3_.visible = false;
         }
         var _loc1_:_SafeCls_6057 = _window.getChildByName("selected") as _SafeCls_6057;
         if(_loc1_ != null)
         {
            _loc1_.visible = false;
         }
      }
      
      public function set diskColor(param1:ColorTransform) : void
      {
         var _loc2_:BitmapData = null;
         var _loc4_:BitmapData = null;
         var _loc3_:BitmapDataAsset = _SafeStr_6541.assets.getAssetByName("icon_cd_big") as BitmapDataAsset;
         if(_loc3_ == null)
         {
            return;
         }
         if(_loc3_.content != null)
         {
            _loc2_ = _loc3_.content as BitmapData;
            _loc4_ = _loc2_.clone();
            if(_loc4_ != null)
            {
               _loc4_.colorTransform(_loc2_.rect,param1);
               this.diskIconBitmap = _loc4_;
            }
         }
      }
      
      public function set playButtonState(param1:int) : void
      {
         var _loc2_:BitmapDataAsset = null;
         if(param1 == 0)
         {
            _loc2_ = _SafeStr_6541.assets.getAssetByName("icon_play") as BitmapDataAsset;
         }
         else if(param1 == 1)
         {
            _loc2_ = _SafeStr_6541.assets.getAssetByName("icon_pause") as BitmapDataAsset;
         }
         else if(param1 == 2)
         {
            _loc2_ = _SafeStr_6541.assets.getAssetByName("icon_download") as BitmapDataAsset;
         }
         if(_loc2_ != null)
         {
            if(_loc2_.content != null)
            {
               this.buttonPlayPauseBitmap = _loc2_.content as BitmapData;
            }
         }
         _SafeStr_9552 = param1;
      }
      
      public function set trackName(param1:String) : void
      {
         var _loc2_:ITextWindow = _window.getChildByName("song_title_text") as ITextWindow;
         if(_loc2_ != null)
         {
            _loc2_.text = param1;
         }
      }
      
      private function set diskIconBitmap(param1:BitmapData) : void
      {
         var _loc2_:_SafeCls_6139 = _window.getChildByName("disk_image") as _SafeCls_6139;
         if(_loc2_ != null)
         {
            _loc2_.bitmap = param1;
         }
      }
      
      private function set buttonToPlaylistBitmap(param1:BitmapData) : void
      {
         assignBitmapDataToButton("button_to_playlist","image_button_to_playlist",param1);
      }
      
      private function set buttonPlayPauseBitmap(param1:BitmapData) : void
      {
         assignBitmapDataToButton("button_play_pause","image_button_play_pause",param1);
      }
      
      private function assignBitmapDataToButton(param1:String, param2:String, param3:BitmapData) : void
      {
         if(param3 == null)
         {
            return;
         }
         var _loc4_:_SafeCls_5986 = _window.getChildByName("action_buttons") as _SafeCls_5986;
         if(_loc4_ == null)
         {
            return;
         }
         _loc4_ = _loc4_.getChildByName(param1) as _SafeCls_5986;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc5_:_SafeCls_6139 = _loc4_.getChildByName(param2) as _SafeCls_6139;
         if(_loc5_ != null)
         {
            _loc5_.bitmap = param3.clone();
            _loc5_.width = param3.width;
            _loc5_.height = param3.height;
         }
      }
      
      private function assignAssetByNameToElement(param1:String, param2:_SafeCls_6139) : void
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
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeCls_6112 = "_-B2X"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_2600 = "_-52B"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_9552 = "_-T1R"
 * @identifier _SafeStr_9612 = "_-o1O"
 * @identifier _SafeStr_9974 = "_-a1V"
 * @identifier _SafeStr_10373 = "_-p7"
 * @identifier _SafeStr_10669 = "_-d1C"
 */
