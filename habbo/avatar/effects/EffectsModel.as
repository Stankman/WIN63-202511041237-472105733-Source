package com.sulake.habbo.avatar.effects
{
   import com.sulake.habbo.avatar.HabboAvatarEditor;
   import com.sulake.habbo.avatar._SafeCls_6231;
   import com.sulake.habbo.avatar.common.CategoryBaseModel;
   import com.sulake.habbo.avatar.common._SafeCls_6181;
   import com.sulake.habbo.inventory._SafeCls_5974;
   import flash.utils.Dictionary;
   
   public class EffectsModel extends CategoryBaseModel implements _SafeCls_6181
   {
      
      public static const GRIDTYPE_EFFECTS:String = "effects";
      
      private var _SafeStr_6990:Dictionary = new Dictionary();
      
      private var _SafeStr_9289:EffectsParamView;
      
      public function EffectsModel(param1:HabboAvatarEditor)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         _SafeStr_4000 = true;
         if(!_SafeStr_6543)
         {
            _SafeStr_6543 = new EffectsView(this);
            _SafeStr_9289 = new EffectsParamView(this,controller.manager.windowManager,controller.manager.assets);
            if(_SafeStr_6543)
            {
               _SafeStr_6543.init();
            }
         }
      }
      
      public function get effects() : Array
      {
         if(controller.manager.inventory == null)
         {
            return [];
         }
         return controller.manager.inventory.getAvatarEffects();
      }
      
      override public function selectPart(param1:String, param2:int) : void
      {
         var _loc3_:_SafeCls_6231 = null;
         setSelectionVisual(param1,_SafeStr_6990[param1],false);
         var _loc5_:int = controller.figureData.avatarEffectType;
         if(param2 == -1 && _loc5_ != -1)
         {
            param2 = int(EffectsView(_SafeStr_6543).getGridIndex(_loc5_));
            for each(var _loc4_ in effects)
            {
               if(_loc4_.type == _loc5_)
               {
                  _loc3_ = _SafeCls_6231(_loc4_);
                  _loc3_.isSelected = true;
                  break;
               }
            }
         }
         else if(param2 == -1 && _loc5_ == -1 || param2 == 0)
         {
            param2 = 0;
            controller.setAvatarEffectType(-1);
            _SafeStr_9289.updateView(null);
         }
         else
         {
            _loc3_ = _SafeCls_6231(effects[param2 - 1]);
            _loc3_.isSelected = true;
            controller.setAvatarEffectType(_loc3_.type);
         }
         _SafeStr_6990[param1] = param2;
         setSelectionVisual(param1,param2,true);
         _SafeStr_9289.updateView(_loc3_);
      }
      
      private function setSelectionVisual(param1:String, param2:int, param3:Boolean) : void
      {
         EffectsView(_SafeStr_6543).updateSelectionVisual(param1,param2,param3);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5974 = "_-yz"
 * @identifier _SafeCls_6181 = "_-y15"
 * @identifier _SafeCls_6231 = "_-c1u"
 * @identifier _SafeStr_4000 = "_-31B"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_6990 = "_-am"
 * @identifier _SafeStr_9289 = "_-1z"
 */
