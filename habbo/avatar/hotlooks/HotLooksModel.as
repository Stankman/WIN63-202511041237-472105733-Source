package com.sulake.habbo.avatar.hotlooks
{
   import _SafePkg_808._SafeCls_807;
   import _SafePkg_1324._SafeCls_1955;
   import _SafePkg_1324._SafeCls_1323;
   import com.sulake.habbo.avatar.HabboAvatarEditor;
   import com.sulake.habbo.avatar.common.CategoryBaseModel;
   import com.sulake.habbo.avatar.common.CategoryData;
   import com.sulake.habbo.avatar.common._SafeCls_6181;
   import com.sulake.habbo.avatar.wardrobe.*;
   import flash.utils.Dictionary;
   
   public class HotLooksModel extends CategoryBaseModel implements _SafeCls_6181
   {
      
      public static const CATEGORY_HOT_LOOKS:String = "hot_looks";
      
      public static const CATEGORY_MY_LOOKS:String = "my_looks";
      
      private static const MAXIMUM_HOT_LOOKS:int = 20;
      
      private var _SafeStr_2829:Dictionary;
      
      private var _SafeStr_8206:_SafeCls_1323;
      
      public function HotLooksModel(param1:HabboAvatarEditor)
      {
         super(param1);
         _SafeStr_2829 = new Dictionary();
         _SafeStr_2829["M"] = [];
         _SafeStr_2829["F"] = [];
         _SafeStr_2829["M.index"] = 0;
         _SafeStr_2829["F.index"] = 0;
         requestHotLooks(param1);
      }
      
      private function requestHotLooks(param1:HabboAvatarEditor) : void
      {
         if(param1.manager.communication)
         {
            _SafeStr_8206 = new _SafeCls_1323(onHotLooksMessage);
            param1.manager.communication.addHabboConnectionMessageEvent(_SafeStr_8206);
            param1.manager.communication.connection.send(new _SafeCls_807(20));
         }
      }
      
      private function onHotLooksMessage(param1:_SafeCls_1323) : void
      {
         for each(var _loc2_ in param1.getParser().hotLooks)
         {
            (_SafeStr_2829[_loc2_.gender.toUpperCase()] as Array).push(new Outfit(_SafeStr_2452,_loc2_.figureString,_loc2_.gender));
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         if(_SafeStr_8206)
         {
            if(controller && controller.manager && controller.manager.communication)
            {
               controller.manager.communication.removeHabboConnectionMessageEvent(_SafeStr_8206);
            }
            _SafeStr_8206 = null;
         }
         _SafeStr_2829 = null;
      }
      
      override protected function init() : void
      {
         if(!_SafeStr_6543)
         {
            _SafeStr_6543 = new HotLooksView(this);
         }
         _SafeStr_6543.init();
         _SafeStr_4000 = true;
      }
      
      public function selectHotLook(param1:int) : void
      {
         var _loc2_:Array = _SafeStr_2829[_SafeStr_2452.gender];
         var _loc3_:Outfit = _loc2_[param1];
         if(_loc3_ != null)
         {
            if(_loc3_.figure == "")
            {
               return;
            }
            _SafeStr_2452.loadAvatarInEditor(_loc3_.figure,_loc3_.gender,_SafeStr_2452.clubMemberLevel);
         }
      }
      
      public function get hotLooks() : Array
      {
         return _SafeStr_2829[_SafeStr_2452.gender];
      }
      
      override public function switchCategory(param1:String = "") : void
      {
      }
      
      override public function getCategoryData(param1:String) : CategoryData
      {
         return null;
      }
      
      override public function selectPart(param1:String, param2:int) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_807 = "_-J1C"
 * @identifier _SafeCls_1323 = "_-ca"
 * @identifier _SafeCls_1955 = "_-PS"
 * @identifier _SafeCls_6181 = "_-y15"
 * @identifier _SafePkg_808 = "_-71x"
 * @identifier _SafePkg_1324 = "_-B1x"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_2829 = "_-I1P"
 * @identifier _SafeStr_4000 = "_-31B"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_8206 = "_-N1I"
 */
