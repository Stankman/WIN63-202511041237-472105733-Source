package com.sulake.habbo.roomevents.wired_setup.uibuilder.styles
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   
   public class IlluminaWiredStyle extends WiredStyle
   {
      
      public static const NAME:String = "illumina";
      
      private var _SafeStr_9582:_SafeCls_5986;
      
      public function IlluminaWiredStyle(param1:HabboUserDefinedRoomEvents)
      {
         super(param1);
         _SafeStr_9582 = _SafeCls_5986(param1.getXmlWindow("wired_style_illumina"));
      }
      
      override protected function get styleTemplate() : _SafeCls_5986
      {
         return _SafeStr_9582;
      }
      
      override public function get radioButtonSpacing() : int
      {
         return 3;
      }
      
      override public function get checkboxSpacing() : int
      {
         return 3;
      }
      
      override public function get checkboxYOffset() : int
      {
         return 2;
      }
      
      override public function get genericHorizontalSpacing() : int
      {
         return 5;
      }
      
      override public function get genericVerticalSpacing() : int
      {
         return 5;
      }
      
      override public function get sectionSpacing() : int
      {
         return 5;
      }
      
      override public function get sectionLeftRightMargin() : int
      {
         return 5;
      }
      
      override public function get headerMargin() : int
      {
         return 5;
      }
      
      override public function get headerBottomMarginWithLink() : int
      {
         return 1;
      }
      
      override public function get headerNameFontSize() : int
      {
         return 12;
      }
      
      override public function get minimumOptionHeight() : int
      {
         return 20;
      }
      
      override public function get minimumOptionSpacing() : int
      {
         return 4;
      }
      
      override public function get optionExtraUnderSpacing() : int
      {
         return 3;
      }
      
      override public function get optionExtraUnderLeftMargin() : int
      {
         return 25;
      }
      
      override public function get LRContainerMargin() : int
      {
         return 9;
      }
      
      override public function get LRContainerSpacing() : int
      {
         return 6;
      }
      
      override public function get LRContainerTopBottomPadding() : int
      {
         return 4;
      }
      
      override public function get inputSourceListMinHeight() : int
      {
         return 23;
      }
      
      override public function get buttonRowSpacing() : int
      {
         return 12;
      }
      
      override public function get menuRightOffset() : int
      {
         return 12;
      }
      
      override public function get frameColor() : uint
      {
         return 14869218;
      }
      
      override public function get backgroundColor() : uint
      {
         return frameColor;
      }
      
      override public function get advancedBackgroundColor() : uint
      {
         return 13421772;
      }
      
      override public function get yellowTextColor() : uint
      {
         return 8685354;
      }
      
      override public function get softTextColor() : uint
      {
         return 3355443;
      }
      
      override public function get name() : String
      {
         return "illumina";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_9582 = "_-W10"
 */
