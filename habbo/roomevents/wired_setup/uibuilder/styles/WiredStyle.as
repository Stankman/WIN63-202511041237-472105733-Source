package com.sulake.habbo.roomevents.wired_setup.uibuilder.styles
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRadioButtonWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6022;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.core.window.components._SafeCls_6144;
   import com.sulake.core.window.components._SafeCls_6016;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   
   public class WiredStyle
   {
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      public function WiredStyle(param1:HabboUserDefinedRoomEvents)
      {
         super();
         _roomEvents = param1;
      }
      
      protected function get styleTemplate() : _SafeCls_5986
      {
         return null;
      }
      
      public function get radioButtonSpacing() : int
      {
         return 0;
      }
      
      public function get checkboxSpacing() : int
      {
         return 0;
      }
      
      public function get checkboxYOffset() : int
      {
         return 0;
      }
      
      public function get genericHorizontalSpacing() : int
      {
         return 0;
      }
      
      public function get genericVerticalSpacing() : int
      {
         return 0;
      }
      
      public function get sectionSpacing() : int
      {
         return 0;
      }
      
      public function get sectionLeftRightMargin() : int
      {
         return 0;
      }
      
      public function get headerMargin() : int
      {
         return 0;
      }
      
      public function get headerBottomMarginWithLink() : int
      {
         return 0;
      }
      
      public function get headerNameFontSize() : int
      {
         return 0;
      }
      
      public function get frameColor() : uint
      {
         return 0;
      }
      
      public function get backgroundColor() : uint
      {
         return 0;
      }
      
      public function get advancedBackgroundColor() : uint
      {
         return 0;
      }
      
      public function get yellowTextColor() : uint
      {
         return 0;
      }
      
      public function get softTextColor() : uint
      {
         return 0;
      }
      
      public function get minimumOptionHeight() : int
      {
         return 0;
      }
      
      public function get minimumOptionSpacing() : int
      {
         return 0;
      }
      
      public function get optionExtraUnderSpacing() : int
      {
         return 0;
      }
      
      public function get optionExtraUnderLeftMargin() : int
      {
         return 0;
      }
      
      public function get LRContainerMargin() : int
      {
         return 0;
      }
      
      public function get LRContainerSpacing() : int
      {
         return 0;
      }
      
      public function get LRContainerTopBottomPadding() : int
      {
         return 0;
      }
      
      public function get inputSourceListMinHeight() : int
      {
         return 0;
      }
      
      public function get buttonRowSpacing() : int
      {
         return 0;
      }
      
      public function get menuRightOffset() : int
      {
         return 0;
      }
      
      public function get name() : String
      {
         return "";
      }
      
      public function get isVolter() : Boolean
      {
         return false;
      }
      
      public function get useInnerBorder() : Boolean
      {
         return false;
      }
      
      public function createSplitterView() : _SafeCls_5986
      {
         return recreateElement("ruler_view") as _SafeCls_5986;
      }
      
      public function createTextView(param1:Boolean = true) : ITextWindow
      {
         return recreateElement(param1 ? "text_bold_view" : "text_view") as ITextWindow;
      }
      
      public function createHtmlView() : _SafeCls_6022
      {
         return recreateElement("text_html") as _SafeCls_6022;
      }
      
      public function createTextInputView() : _SafeCls_5959
      {
         return recreateElement("input_template") as _SafeCls_5959;
      }
      
      public function createCheckboxView() : _SafeCls_6016
      {
         return recreateElement("checkbox_view") as _SafeCls_6016;
      }
      
      public function createRadioButtonView() : IRadioButtonWindow
      {
         return recreateElement("radiobutton_view") as IRadioButtonWindow;
      }
      
      public function createExpandCollapseSectionRegion() : IRegionWindow
      {
         return recreateElement("expand_collapse_region") as IRegionWindow;
      }
      
      public function createSourceTypeSelector() : IItemListWindow
      {
         return recreateElement("sourcetype_selector_view") as IItemListWindow;
      }
      
      public function createDropdown() : _SafeCls_6144
      {
         return recreateElement("dropdown_view") as _SafeCls_6144;
      }
      
      public function createSlider() : _SafeCls_5986
      {
         return recreateElement("slider") as _SafeCls_5986;
      }
      
      public function createButton() : _SafeCls_5973
      {
         return recreateElement("button") as _SafeCls_5973;
      }
      
      public function createIconButton(param1:String) : _SafeCls_5959
      {
         return recreateElement("iconbutton_" + param1);
      }
      
      public function createMiniButton() : _SafeCls_5959
      {
         return recreateElement("mini_button_view");
      }
      
      public function createFrame() : _SafeCls_6138
      {
         return recreateElement("frame") as _SafeCls_6138;
      }
      
      public function createQuickMenu() : _SafeCls_5986
      {
         return recreateElement("quick_menu") as _SafeCls_5986;
      }
      
      public function createInnerBorder() : _SafeCls_6057
      {
         return recreateElement("inner_border") as _SafeCls_6057;
      }
      
      private function recreateElement(param1:String) : _SafeCls_5959
      {
         var _loc2_:_SafeCls_5959 = styleTemplate.findChildByName(param1);
         _loc2_ = _loc2_.clone();
         _loc2_.visible = true;
         return _loc2_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6016 = "_-U1v"
 * @identifier _SafeCls_6022 = "_-K2"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6144 = "_-Qo"
 */
