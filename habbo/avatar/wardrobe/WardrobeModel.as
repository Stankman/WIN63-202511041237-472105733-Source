package com.sulake.habbo.avatar.wardrobe
{
   import _SafePkg_283._SafeCls_2041;
   import com.sulake.core.utils.ErrorReportStorage;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.avatar.HabboAvatarEditor;
   import com.sulake.habbo.avatar.common.ISideContentModel;
   
   public class WardrobeModel implements ISideContentModel
   {
      
      private var _SafeStr_2452:HabboAvatarEditor;
      
      private var _SafeStr_6543:WardrobeView;
      
      private var _SafeStr_6626:_SafeCls_58;
      
      private var _SafeStr_4000:Boolean = false;
      
      public function WardrobeModel(param1:HabboAvatarEditor)
      {
         super();
         _SafeStr_2452 = param1;
      }
      
      public function dispose() : void
      {
         _SafeStr_2452 = null;
         for each(var _loc1_ in _SafeStr_6626)
         {
            _loc1_.dispose();
            _loc1_ = null;
         }
         _SafeStr_6626 = null;
         if(_SafeStr_6543)
         {
            _SafeStr_6543.dispose();
            _SafeStr_6543 = null;
         }
         _SafeStr_4000 = false;
      }
      
      public function reset() : void
      {
         _SafeStr_4000 = false;
      }
      
      private function init() : void
      {
         if(_SafeStr_6543)
         {
            _SafeStr_6543.dispose();
         }
         _SafeStr_6543 = new WardrobeView(this);
         if(_SafeStr_2452.handler != null)
         {
            _SafeStr_2452.handler.getWardrobe();
         }
         if(_SafeStr_6626)
         {
            for each(var _loc2_ in _SafeStr_6626)
            {
               _loc2_.dispose();
               _loc2_ = null;
            }
         }
         _SafeStr_6626 = new _SafeCls_58();
         var _loc1_:int = 1;
         while(true)
         {
            _SafeStr_6626.add(0,new WardrobeSlot(_SafeStr_6543.slotWindowTemplate,_SafeStr_2452,0,isSlotEnabled(0)));
            _loc1_++;
         }
      }
      
      public function get controller() : HabboAvatarEditor
      {
         return _SafeStr_2452;
      }
      
      public function getWindowContainer() : _SafeCls_5986
      {
         if(!_SafeStr_4000)
         {
            init();
         }
         return _SafeStr_6543.getWindowContainer();
      }
      
      private function updateView() : void
      {
         _SafeStr_6543.update();
      }
      
      public function updateSlots(param1:int, param2:Array) : void
      {
         var _loc3_:WardrobeSlot = null;
         if(!_SafeStr_4000)
         {
            return;
         }
         if(!param2)
         {
            ErrorReportStorage.addDebugData("WardrobeModel","updateSlots: outfits is null!");
         }
         if(!_SafeStr_6626)
         {
            ErrorReportStorage.addDebugData("WardrobeModel","updateSlots: _slots is null!");
         }
         for each(var _loc4_ in param2)
         {
            _loc3_ = _SafeStr_6626.getValue(_loc4_.slotId) as WardrobeSlot;
            if(_loc3_)
            {
               _loc3_.update(_loc4_.figureString,_loc4_.gender,isSlotEnabled(_loc3_.id));
            }
         }
      }
      
      private function isSlotEnabled(param1:int) : Boolean
      {
         if(param1 <= 5)
         {
            return _SafeStr_2452.manager.sessionData.hasClub;
         }
         return _SafeStr_2452.manager.sessionData.hasVip;
      }
      
      public function get slots() : Array
      {
         return _SafeStr_6626.getValues();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_2041 = "_-b1N"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafePkg_283 = "_-E2l"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_4000 = "_-31B"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_6626 = "_-n1u"
 */
