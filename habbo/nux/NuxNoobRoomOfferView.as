package com.sulake.habbo.nux
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowMouseEvent;
   
   public class NuxNoobRoomOfferView
   {
      
      private var _frame:_SafeCls_6138;
      
      private var _SafeStr_6578:HabboNuxDialogs;
      
      public function NuxNoobRoomOfferView(param1:HabboNuxDialogs)
      {
         super();
         _SafeStr_6578 = param1;
         show();
      }
      
      public function dispose() : void
      {
         if(_frame)
         {
            _frame.dispose();
            _frame = null;
         }
         _SafeStr_6578 = null;
      }
      
      private function hide() : void
      {
         if(_SafeStr_6578)
         {
            _SafeStr_6578.destroyNuxOfferView();
         }
      }
      
      private function show() : void
      {
         if(_frame != null)
         {
            return;
         }
         var _loc3_:XmlAsset = _SafeStr_6578.assets.getAssetByName("nux_noob_room_offer_xml") as XmlAsset;
         _frame = _SafeStr_6578.windowManager.buildFromXML(_loc3_.content as XML) as _SafeCls_6138;
         if(_frame == null)
         {
            throw new Error("Failed to construct window from XML!");
         }
         _frame.x = _frame.y = 20;
         var _loc1_:_SafeCls_5959 = _frame.findChildByName("btnGo");
         if(_loc1_)
         {
            _loc1_.addEventListener("WME_CLICK",onGo);
         }
         var _loc2_:_SafeCls_5959 = _frame.findChildByTag("close");
         if(_loc2_)
         {
            _loc2_.addEventListener("WME_CLICK",onClose);
         }
      }
      
      private function onGo(param1:WindowMouseEvent) : void
      {
         _SafeStr_6578.context.createLinkEvent("navigator/goto/predefined_noob_lobby");
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         _SafeStr_6578.destroyNoobRoomOfferView();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeStr_6578 = "_-w1v"
 */
