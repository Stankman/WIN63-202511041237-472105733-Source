package com.sulake.habbo.navigator.roomsettings
{
   import _SafePkg_237._SafeCls_1235;
   import _SafePkg_174._SafeCls_2059;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components._SafeCls_6144;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.navigator._SafeCls_4297;
   import com.sulake.habbo.window.utils.IModalDialog;
   
   public class EnforceCategoryCtrl
   {
      
      private var _navigator:_SafeCls_4297;
      
      private var _window:_SafeCls_6138;
      
      private var _SafeStr_6834:IModalDialog;
      
      private var _SafeStr_8459:int = 0;
      
      private var _SafeStr_9610:int = 0;
      
      private var _SafeStr_8068:Array = [];
      
      public function EnforceCategoryCtrl(param1:_SafeCls_4297)
      {
         super();
         _navigator = param1;
      }
      
      public function show(param1:int) : void
      {
         close();
         _SafeStr_6834 = _navigator.windowManager.buildModalDialogFromXML(_navigator.assets.getAssetByName("enforce_category_xml").content as XML);
         _window = _SafeStr_6834.rootWindow as _SafeCls_6138;
         _window.procedure = windowProcedure;
         _window.center();
         _window.findChildByName("header_button_close").visible = false;
         var _loc2_:_SafeCls_6144 = _window.findChildByName("trade_mode") as _SafeCls_6144;
         var _loc5_:Array = [];
         _loc5_.push("${navigator.roomsettings.trade_not_allowed}");
         _loc5_.push("${navigator.roomsettings.trade_not_with_Controller}");
         _loc5_.push("${navigator.roomsettings.trade_allowed}");
         _loc2_.populate(_loc5_);
         _loc2_.selection = 0;
         var _loc6_:_SafeCls_6144 = _window.findChildByName("category") as _SafeCls_6144;
         _SafeStr_8068 = [];
         for each(var _loc7_ in _navigator.data.visibleCategories)
         {
            if(!_loc7_.automatic && (!_loc7_.staffOnly || _loc7_.staffOnly && _navigator.sessionData.hasSecurity(7)))
            {
               _SafeStr_8068.push(_loc7_);
            }
         }
         var _loc3_:Array = [];
         for each(var _loc4_ in _SafeStr_8068)
         {
            _loc3_.push(_loc4_.visibleName);
         }
         _loc6_.populate(_loc3_);
         _loc6_.selection = 0;
      }
      
      private function close() : void
      {
         if(_SafeStr_6834 && _window)
         {
            _SafeStr_6834.dispose();
            _SafeStr_6834 = null;
            _window = null;
         }
      }
      
      private function windowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:int = 0;
         if(param1.type == "WME_CLICK")
         {
            var _loc4_:* = param2.name;
            if("ok" === _loc4_)
            {
               _loc3_ = int(_SafeCls_2059(_SafeStr_8068[Math.max(0,_SafeStr_8459)]).nodeId);
               _navigator.communication.connection.send(new _SafeCls_1235(_navigator.data.currentRoomId,_loc3_,_SafeStr_9610));
               close();
            }
         }
         else if(param1.type == "WE_SELECTED")
         {
            switch(param2.name)
            {
               case "category":
                  _SafeStr_8459 = _SafeCls_6144(param2).selection;
                  break;
               case "trade_mode":
                  _SafeStr_9610 = _SafeCls_6144(param2).selection;
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1235 = "_-I2x"
 * @identifier _SafeCls_2059 = "_-Dq"
 * @identifier _SafeCls_4297 = "_-AX"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6144 = "_-Qo"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafePkg_237 = "_-Y1m"
 * @identifier _SafeStr_6834 = "_-81D"
 * @identifier _SafeStr_8068 = "_-22u"
 * @identifier _SafeStr_8459 = "_-S1M"
 * @identifier _SafeStr_9610 = "_-31S"
 */
