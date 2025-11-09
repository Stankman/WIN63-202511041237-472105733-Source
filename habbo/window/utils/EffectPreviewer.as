package com.sulake.habbo.window.utils
{
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.habbo.avatar._SafeCls_4301;
   import com.sulake.habbo.avatar._SafeCls_5991;
   import com.sulake.habbo.avatar._SafeCls_4502;
   import com.sulake.habbo.room.preview.RoomPreviewer;
   import com.sulake.habbo.window.widgets.IRoomPreviewerWidget;
   
   public class EffectPreviewer implements _SafeCls_4502
   {
      
      private static var _SafeStr_10105:int = 2;
      
      private var _SafeStr_6628:_SafeCls_6062;
      
      private var _avatarRenderManager:_SafeCls_4301;
      
      private var _SafeStr_2472:Boolean;
      
      public function EffectPreviewer(param1:_SafeCls_6062, param2:_SafeCls_4301)
      {
         super();
         _SafeStr_6628 = param1;
         _avatarRenderManager = param2;
         roomPreviewer.updateRoomWallsAndFloorVisibility(false,false);
      }
      
      public function update(param1:String, param2:int) : void
      {
         var _loc3_:_SafeCls_5991 = null;
         roomPreviewer.updateRoomWallsAndFloorVisibility(false,false);
         var _loc4_:RoomPreviewer = roomPreviewer;
         if(_loc4_.isRoomEngineReady)
         {
            _loc4_.addAvatarIntoRoom(param1,param2);
            _loc4_.updateAvatarDirection(_SafeStr_10105,_SafeStr_10105);
            _loc4_.updatePreviewRoomView(true);
            _loc4_.updateRoomEngine();
         }
         else
         {
            _loc3_ = _avatarRenderManager.createAvatarImage(param1,"h",null,this);
            widget.showPreview(_loc3_.getCroppedImage("full"));
         }
      }
      
      public function avatarImageReady(param1:String) : void
      {
         if(!_SafeStr_2472)
         {
            var _loc2_:_SafeCls_5991 = _avatarRenderManager.createAvatarImage(param1,"h",null,this);
            widget.showPreview(null.getCroppedImage("full"));
         }
      }
      
      public function dispose() : void
      {
         if(_SafeStr_2472)
         {
            return;
         }
         _SafeStr_2472 = true;
         roomPreviewer.reset(true);
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      private function get widget() : IRoomPreviewerWidget
      {
         return _SafeStr_6628.widget as IRoomPreviewerWidget;
      }
      
      private function get roomPreviewer() : RoomPreviewer
      {
         return widget.roomPreviewer;
      }
      
      public function set visible(param1:Boolean) : void
      {
         _SafeStr_6628.visible = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4301 = "_-82z"
 * @identifier _SafeCls_4502 = "_-MO"
 * @identifier _SafeCls_5991 = "_-Ag"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_6628 = "_-51p"
 * @identifier _SafeStr_10105 = "_-f1q"
 */
