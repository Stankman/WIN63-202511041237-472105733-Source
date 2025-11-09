package com.sulake.habbo.avatar.effects
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.avatar._SafeCls_6231;
   import com.sulake.habbo.avatar.common.*;
   
   public class AvatarEditorGridViewEffects implements _SafeCls_6272
   {
      
      private var _SafeStr_6543:_SafeCls_5986;
      
      private var _SafeStr_9814:Boolean = true;
      
      private var _SafeStr_6558:_SafeCls_6181;
      
      private var _SafeStr_2629:String;
      
      private var _SafeStr_7075:IItemGridWindow;
      
      private var _effectItems:Vector.<AvatarEditorGridItemEffect>;
      
      private var _SafeStr_8034:_SafeCls_5959;
      
      private var _SafeStr_2752:_SafeCls_5959;
      
      public function AvatarEditorGridViewEffects(param1:_SafeCls_5986)
      {
         super();
         _SafeStr_6543 = param1;
         _SafeStr_7075 = _SafeStr_6543.findChildByName("thumbs") as IItemGridWindow;
         _SafeStr_8034 = _SafeStr_6543.findChildByName("content_notification");
         _SafeStr_2752 = _SafeStr_6543.findChildByName("content_title");
      }
      
      public function dispose() : void
      {
         if(_SafeStr_7075)
         {
            _SafeStr_7075.dispose();
            _SafeStr_7075 = null;
         }
         _SafeStr_6558 = null;
         if(_SafeStr_6543)
         {
            _SafeStr_6543.dispose();
            _SafeStr_6543 = null;
         }
      }
      
      public function get window() : _SafeCls_5986
      {
         return _SafeStr_6543;
      }
      
      public function initFromList(param1:_SafeCls_6181, param2:String) : void
      {
         _SafeStr_6558 = param1;
         _SafeStr_2629 = param2;
         _SafeStr_6543.visible = true;
         var _loc3_:Array = EffectsModel(_SafeStr_6558).effects;
         _SafeStr_7075.removeGridItems();
         _effectItems = new Vector.<AvatarEditorGridItemEffect>();
         if(_loc3_.length == 0)
         {
            _SafeStr_2752.visible = true;
            _SafeStr_8034.visible = true;
         }
         else
         {
            _SafeStr_8034.visible = false;
            _SafeStr_2752.visible = false;
            var _loc5_:AvatarEditorGridItemEffect = new AvatarEditorGridItemEffect(null,_SafeStr_6558.controller.manager.windowManager,_SafeStr_6558.controller.manager.assets);
            addGridItem(null);
            for each(var _loc4_ in _loc3_)
            {
               _loc5_ = new AvatarEditorGridItemEffect(_loc4_,_SafeStr_6558.controller.manager.windowManager,_SafeStr_6558.controller.manager.assets);
               addGridItem(null);
            }
         }
         showPalettes(0);
         _SafeStr_9814 = false;
      }
      
      private function addGridItem(param1:AvatarEditorGridItemEffect) : void
      {
         param1.window.procedure = partEventProc;
         _effectItems.push(param1);
         _SafeStr_7075.addGridItem(param1.window);
      }
      
      public function showPalettes(param1:int) : void
      {
         var _loc3_:_SafeCls_5959 = _SafeStr_6543.findChildByName("palette0");
         var _loc2_:_SafeCls_5959 = _SafeStr_6543.findChildByName("palette1");
         _loc3_.visible = false;
         _loc2_.visible = false;
      }
      
      public function get firstView() : Boolean
      {
         return _SafeStr_9814;
      }
      
      public function updateSelection(param1:int, param2:Boolean) : void
      {
         if(param1 >= 0 && param1 < _effectItems.length)
         {
            _effectItems[param1].selected = param2;
         }
      }
      
      public function getGridIndex(param1:int) : int
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _effectItems.length)
         {
            if(_effectItems[_loc2_].effectType == param1)
            {
               return _loc2_;
            }
            _loc2_++;
         }
         return -1;
      }
      
      private function partEventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_DOWN")
         {
            var _loc3_:int = _SafeStr_7075.getGridItemIndex(param1.window);
            _SafeStr_6558.selectPart(_SafeStr_2629,0);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6181 = "_-y15"
 * @identifier _SafeCls_6231 = "_-c1u"
 * @identifier _SafeCls_6272 = "_-W"
 * @identifier _SafeStr_2629 = "_-E1c"
 * @identifier _SafeStr_2752 = "_-H1b"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_6558 = "_-b1t"
 * @identifier _SafeStr_7075 = "_-f1B"
 * @identifier _SafeStr_8034 = "_-nI"
 * @identifier _SafeStr_9814 = "_-l16"
 */
