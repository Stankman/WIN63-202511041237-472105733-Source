package com.sulake.habbo.window.utils.tableview
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6057;
   
   public class CellTemplate
   {
      
      private var _SafeStr_7641:IRegionWindow;
      
      private var _highlightBorderTemplate:_SafeCls_6057;
      
      private var _SafeStr_9119:ITextWindow;
      
      private var _SafeStr_9394:ITextFieldWindow;
      
      private var _SafeStr_9264:IRegionWindow;
      
      private var _SafeStr_9214:IRegionWindow;
      
      public function CellTemplate(param1:IRegionWindow)
      {
         super();
         _SafeStr_7641 = param1;
         _highlightBorderTemplate = param1.findChildByName("highlight_border") as _SafeCls_6057;
         _SafeStr_9119 = param1.findChildByName("element_text") as ITextWindow;
         _SafeStr_9394 = param1.findChildByName("element_input") as ITextFieldWindow;
         _SafeStr_9264 = param1.findChildByName("link_container") as IRegionWindow;
         _SafeStr_9214 = param1.findChildByName("extra_button") as IRegionWindow;
         _SafeStr_7641.removeChild(_SafeStr_9214);
         _SafeStr_7641.removeChild(_SafeStr_9264);
         _SafeStr_7641.removeChild(_SafeStr_9394);
         _SafeStr_7641.removeChild(_SafeStr_9119);
         _SafeStr_7641.removeChild(_highlightBorderTemplate);
      }
      
      public function clone() : IRegionWindow
      {
         return _SafeStr_7641.clone() as IRegionWindow;
      }
      
      public function createHighlightBorder(param1:_SafeCls_5986) : _SafeCls_6057
      {
         return fixAlignmentsAndAdd(_highlightBorderTemplate,param1) as _SafeCls_6057;
      }
      
      public function createElementText(param1:_SafeCls_5986) : ITextWindow
      {
         return fixAlignmentsAndAdd(_SafeStr_9119,param1) as ITextWindow;
      }
      
      public function createElementInput(param1:_SafeCls_5986) : ITextFieldWindow
      {
         return fixAlignmentsAndAdd(_SafeStr_9394,param1) as ITextFieldWindow;
      }
      
      public function createLinkContainer(param1:_SafeCls_5986) : IRegionWindow
      {
         return fixAlignmentsAndAdd(_SafeStr_9264,param1) as IRegionWindow;
      }
      
      public function createExtraButton(param1:_SafeCls_5986) : IRegionWindow
      {
         return fixAlignmentsAndAdd(_SafeStr_9214,param1) as IRegionWindow;
      }
      
      private function fixAlignmentsAndAdd(param1:_SafeCls_5959, param2:_SafeCls_5986) : _SafeCls_5959
      {
         var _loc3_:int = param2.width - _SafeStr_7641.width;
         var _loc4_:_SafeCls_5959 = param1.clone();
         var _loc5_:uint = param1.param;
         var _loc6_:int = param1.x;
         var _loc8_:int = param1.width;
         var _loc7_:uint = uint(_loc5_ & 0xC0);
         if(_loc7_ == 128)
         {
            _loc8_ += _loc3_;
         }
         else if(_loc7_ == 64)
         {
            _loc6_ += _loc3_;
         }
         else if(_loc7_ == 192)
         {
            if(param2.width < param1.width && param1.getParamFlag(16))
            {
               _loc6_ = 0;
            }
            else
            {
               _loc6_ = Math.floor(param2.width / 2) - Math.floor(_loc8_ / 2);
            }
         }
         _loc4_.x = _loc6_;
         _loc4_.width = _loc8_;
         param2.addChild(_loc4_);
         return _loc4_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeStr_7641 = "_-bR"
 * @identifier _SafeStr_9119 = "_-k11"
 * @identifier _SafeStr_9214 = "_-42W"
 * @identifier _SafeStr_9264 = "_-C2i"
 * @identifier _SafeStr_9394 = "_-MN"
 */
