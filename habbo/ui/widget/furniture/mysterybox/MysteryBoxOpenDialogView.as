package com.sulake.habbo.ui.widget.furniture.mysterybox
{
   import _SafePkg_773._SafeCls_1038;
   import _SafePkg_773._SafeCls_772;
   import _SafePkg_773._SafeCls_873;
   import _SafePkg_893._SafeCls_892;
   import _SafePkg_1567._SafeCls_1707;
   import _SafePkg_184._SafeCls_761;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.room._SafeCls_6123;
   import com.sulake.habbo.room._SafeCls_5993;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.ui.widget.furniture.contextmenu.FurnitureContextMenuWidget;
   import com.sulake.habbo.window.utils.IModalDialog;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   
   public class MysteryBoxOpenDialogView implements _SafeCls_47, _SafeCls_5993
   {
      
      private var _disposed:Boolean;
      
      private var _SafeStr_6541:FurnitureContextMenuWidget;
      
      private var _SafeStr_6834:IModalDialog;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_6981:IRoomObject;
      
      private var _SafeStr_8543:_SafeCls_772;
      
      private var _SafeStr_8546:_SafeCls_873;
      
      private var _SafeStr_8691:_SafeCls_1038;
      
      private var _SafeStr_8299:int = -1;
      
      public function MysteryBoxOpenDialogView(param1:FurnitureContextMenuWidget)
      {
         super();
         _SafeStr_6541 = param1;
         _SafeStr_8543 = new _SafeCls_772(onShowMysteryBoxWait);
         _SafeStr_8546 = new _SafeCls_873(onCancelMysteryBoxWait);
         _SafeStr_8691 = new _SafeCls_1038(onGotMysteryBoxPrize);
         connection.addMessageEvent(_SafeStr_8543);
         connection.addMessageEvent(_SafeStr_8546);
         connection.addMessageEvent(_SafeStr_8691);
      }
      
      private function onShowMysteryBoxWait(param1:_SafeCls_772) : void
      {
         showWaitWindow();
      }
      
      private function onCancelMysteryBoxWait(param1:_SafeCls_873) : void
      {
         closeWindow();
      }
      
      private function onGotMysteryBoxPrize(param1:_SafeCls_1038) : void
      {
         var _loc2_:_SafeCls_1707 = param1.getParser();
         showRewardWindow(_loc2_.contentType,_loc2_.classId);
      }
      
      private function showWaitWindow() : void
      {
         closeWindow();
         var _loc1_:XML = _SafeStr_6541.assets.getAssetByName("mystery_box_open_dialog").content as XML;
         _SafeStr_6834 = _SafeStr_6541.handler.container.windowManager.buildModalDialogFromXML(_loc1_);
         _window = _SafeStr_6834.rootWindow as _SafeCls_5986;
         _window.procedure = waitWindowProcedure;
         var _loc4_:Boolean = _SafeStr_6541.handler.container.isOwnerOfFurniture(_SafeStr_6981);
         var _loc5_:String = _loc4_ ? "mysterybox.dialog.owner." : "mysterybox.dialog.other.";
         _window.caption = "${" + _loc5_ + "title}";
         _window.findChildByName("subtitle_text").caption = "${" + _loc5_ + "subtitle}";
         _window.findChildByName("waiting_text").caption = "${" + _loc5_ + "waiting}";
         _window.findChildByName("cancel_button").caption = "${" + _loc5_ + "cancel}";
         IStaticBitmapWrapperWindow(_window.findChildByName("reward_base")).assetUri = _loc4_ ? "mysterybox_box_base" : "mysterybox_key_base";
         IStaticBitmapWrapperWindow(_window.findChildByName("reward_overlay")).assetUri = _loc4_ ? "mysterybox_box_overlay" : "mysterybox_key_overlay";
         IStaticBitmapWrapperWindow(_window.findChildByName("needed_base")).assetUri = _loc4_ ? "mysterybox_key_base" : "mysterybox_box_base";
         IStaticBitmapWrapperWindow(_window.findChildByName("needed_overlay")).assetUri = _loc4_ ? "mysterybox_key_overlay" : "mysterybox_box_overlay";
         var _loc6_:ISessionDataManager = _SafeStr_6541.handler.container.sessionDataManager;
         var _loc2_:String = _loc4_ ? _loc6_.mysteryBoxColor : _loc6_.mysteryKeyColor;
         if(_loc2_ == null || _loc2_ == "")
         {
            return;
         }
         var _loc3_:uint = uint(MysteryBoxToolbarExtension.KEY_COLORS[_loc2_.toLowerCase()]);
         _window.findChildByName("reward_base").color = _loc3_;
         _window.findChildByName("needed_base").color = _loc3_;
      }
      
      private function waitWindowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param1.target.name)
         {
            case "header_button_close":
            case "cancel_button":
               closeWindow();
               connection.send(new _SafeCls_892(_SafeStr_6541.handler.container.getFurnitureOwnerId(_SafeStr_6981)));
         }
      }
      
      private function showRewardWindow(param1:String, param2:int) : void
      {
         closeWindow();
         var _loc3_:XML = _SafeStr_6541.assets.getAssetByName("mystery_box_reward").content as XML;
         _SafeStr_6834 = _SafeStr_6541.handler.container.windowManager.buildModalDialogFromXML(_loc3_);
         _window = _SafeStr_6834.rootWindow as _SafeCls_5986;
         _window.procedure = rewardWindowProcedure;
         _SafeStr_8299 = -1;
         var _loc4_:_SafeCls_6123 = null;
         switch(param1)
         {
            case "s":
               _loc4_ = _SafeStr_6541.handler.container.roomEngine.getFurnitureImage(param2,new Vector3d(90,0,0),64,this,0);
               break;
            case "i":
               _loc4_ = _SafeStr_6541.handler.container.roomEngine.getWallItemImage(param2,new Vector3d(90,0,0),64,this,0);
               break;
            case "e":
               rewardBitmap = _SafeStr_6541.handler.container.catalog.getPixelEffectIcon(param2);
               break;
            case "h":
               rewardBitmap = _SafeStr_6541.handler.container.catalog.getSubscriptionProductIcon(param2);
               break;
            default:
               return;
         }
         if(_loc4_ != null)
         {
            if(_loc4_.data != null)
            {
               rewardBitmap = _loc4_.data;
            }
            _SafeStr_8299 = _loc4_.id;
         }
      }
      
      private function set rewardBitmap(param1:BitmapData) : void
      {
         if(_window == null || Boolean(_window.disposed))
         {
            return;
         }
         var _loc3_:_SafeCls_6139 = _window.findChildByName("reward_image") as _SafeCls_6139;
         var _loc2_:_SafeCls_5959 = _window.findChildByName("bitmap_container");
         _loc3_.bitmap = param1;
         _loc2_.width = param1.width;
         _loc2_.height = param1.height;
         _loc2_.width++;
      }
      
      private function rewardWindowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param1.target.name)
         {
            case "header_button_close":
            case "close_button":
               closeWindow();
         }
      }
      
      private function closeWindow() : void
      {
         if(_SafeStr_6834 != null && !_SafeStr_6834.disposed)
         {
            _window = null;
            _SafeStr_6834.dispose();
            _SafeStr_6834 = null;
         }
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         closeWindow();
         connection.removeMessageEvent(_SafeStr_8543);
         connection.removeMessageEvent(_SafeStr_8546);
         connection.removeMessageEvent(_SafeStr_8691);
         _SafeStr_8543 = null;
         _SafeStr_8546 = null;
         _SafeStr_8691 = null;
         _SafeStr_6981 = null;
         _SafeStr_6541 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function startOpenFlow(param1:IRoomObject) : void
      {
         _SafeStr_6981 = param1;
         connection.send(new _SafeCls_761(param1.getId()));
      }
      
      private function get connection() : IConnection
      {
         return _SafeStr_6541.handler.container.connection;
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         if(param1 == _SafeStr_8299)
         {
            _SafeStr_8299 = -1;
            rewardBitmap = param2;
         }
      }
      
      public function imageFailed(param1:int) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_761 = "_-ky"
 * @identifier _SafeCls_772 = "_-H2u"
 * @identifier _SafeCls_873 = "_-m1f"
 * @identifier _SafeCls_892 = "_-r1f"
 * @identifier _SafeCls_1038 = "_-5d"
 * @identifier _SafeCls_1707 = "_-12"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5993 = "_-y1q"
 * @identifier _SafeCls_6123 = "_-d1X"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_184 = "_-M1C"
 * @identifier _SafePkg_773 = "_-2i"
 * @identifier _SafePkg_893 = "_-9E"
 * @identifier _SafePkg_1567 = "_-Ea"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6834 = "_-81D"
 * @identifier _SafeStr_6981 = "_-92S"
 * @identifier _SafeStr_8299 = "_-O18"
 * @identifier _SafeStr_8543 = "_-bB"
 * @identifier _SafeStr_8546 = "_-C2J"
 * @identifier _SafeStr_8691 = "_-sl"
 */
