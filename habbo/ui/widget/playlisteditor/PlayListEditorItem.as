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
   
   public class PlayListEditorItem
   {
      
      public static const ICON_STATE_NORMAL:String = "PLEI_ICON_STATE_NORMAL";
      
      public static const ICON_STATE_PLAYING:String = "PLEI_ICON_STATE_PLAYING";
      
      private static const BG_COLOR_SELECTED:uint = 14283002;
      
      private static const BG_COLOR_UNSELECTED:uint = 15856113;
      
      private var _SafeStr_6541:PlayListEditorWidget;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_9499:_SafeCls_6112 = null;
      
      private var _SafeStr_7217:ColorTransform;
      
      public function PlayListEditorItem(param1:PlayListEditorWidget, param2:String, param3:String, param4:ColorTransform)
      {
         super();
         _SafeStr_6541 = param1;
         _SafeStr_7217 = param4;
         createWindow();
         setIconState("PLEI_ICON_STATE_NORMAL");
         deselect();
         trackName = param2;
         trackAuthor = param3;
         diskColor = param4;
      }
      
      public function get window() : _SafeCls_5959
      {
         return _window as _SafeCls_5959;
      }
      
      public function get removeButton() : _SafeCls_6112
      {
         return _SafeStr_9499;
      }
      
      private function createWindow() : void
      {
         if(_SafeStr_6541 == null)
         {
            return;
         }
         var _loc2_:XmlAsset = _SafeStr_6541.assets.getAssetByName("playlisteditor_playlist_item") as XmlAsset;
         _window = _SafeStr_6541.windowManager.buildFromXML(_loc2_.content as XML) as _SafeCls_5986;
         if(_window == null)
         {
            throw new Error("Failed to construct window from XML!");
         }
         var _loc3_:BitmapDataAsset = _SafeStr_6541.assets.getAssetByName("icon_arrow_left") as BitmapDataAsset;
         assignAssetByNameToElement("jb_icon_disc",_window.getChildByName("song_name_icon_bitmap") as _SafeCls_6139);
         assignAssetByNameToElement("jb_icon_composer",_window.getChildByName("author_name_icon_bitmap") as _SafeCls_6139);
         var _loc1_:_SafeCls_5986 = _window.getChildByName("action_buttons") as _SafeCls_5986;
         if(_loc1_ != null)
         {
            _loc1_ = _loc1_.getChildByName("button_border") as _SafeCls_5986;
            if(_loc1_ != null)
            {
               _SafeStr_9499 = _loc1_.getChildByName("button_remove_from_playlist") as _SafeCls_6112;
            }
         }
      }
      
      public function select() : void
      {
         var _loc2_:_SafeCls_6057 = _window.getChildByName("background") as _SafeCls_6057;
         if(_loc2_ != null)
         {
            _loc2_.color = 14283002;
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
      
      public function setIconState(param1:String) : void
      {
         var _loc3_:BitmapDataAsset = null;
         var _loc2_:BitmapData = null;
         switch(param1)
         {
            case "PLEI_ICON_STATE_NORMAL":
               diskColor = _SafeStr_7217;
               break;
            case "PLEI_ICON_STATE_PLAYING":
               _loc3_ = _SafeStr_6541.assets.getAssetByName("icon_notes_small") as BitmapDataAsset;
               if(_loc3_ == null)
               {
                  return;
               }
               if(_loc3_.content != null)
               {
                  _loc2_ = _loc3_.content as BitmapData;
                  this.diskIconBitmap = _loc2_.clone();
               }
         }
      }
      
      public function set diskColor(param1:ColorTransform) : void
      {
         var _loc2_:BitmapData = null;
         var _loc4_:BitmapData = null;
         var _loc3_:BitmapDataAsset = _SafeStr_6541.assets.getAssetByName("icon_cd_small") as BitmapDataAsset;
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
      
      public function set trackName(param1:String) : void
      {
         var _loc2_:ITextWindow = _window.getChildByName("song_title_text") as ITextWindow;
         if(_loc2_ != null)
         {
            _loc2_.text = param1;
         }
      }
      
      public function set trackAuthor(param1:String) : void
      {
         var _loc2_:ITextWindow = _window.getChildByName("song_author_text") as ITextWindow;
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
      
      private function set buttonRemoveBitmap(param1:BitmapData) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_5986 = _window.getChildByName("action_buttons") as _SafeCls_5986;
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_ = _loc2_.getChildByName("button_border") as _SafeCls_5986;
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_ = _loc2_.getChildByName("button_remove_from_playlist") as _SafeCls_5986;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:_SafeCls_6139 = _loc2_.getChildByName("button_remove_from_playlist_image") as _SafeCls_6139;
         if(_loc3_ != null)
         {
            _loc3_.bitmap = param1.clone();
            _loc3_.width = param1.width;
            _loc3_.height = param1.height;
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
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_7217 = "_-l13"
 * @identifier _SafeStr_9499 = "_-G1B"
 */
