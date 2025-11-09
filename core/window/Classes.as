package com.sulake.core.window
{
   import com.sulake.core.window.components.*;
   import flash.utils.Dictionary;
   
   public class Classes
   {
      
      protected static var _SafeStr_6550:Dictionary;
      
      public function Classes()
      {
         super();
      }
      
      public static function init() : void
      {
         if(!_SafeStr_6550)
         {
            _SafeStr_6550 = new Dictionary();
            _SafeStr_6550[0] = WindowController;
            _SafeStr_6550[40] = ActivatorController;
            _SafeStr_6550[2] = BackgroundController;
            _SafeStr_6550[30] = BorderController;
            _SafeStr_6550[17] = BoxSizerController;
            _SafeStr_6550[45] = BubbleController;
            _SafeStr_6550[46] = WindowController;
            _SafeStr_6550[47] = WindowController;
            _SafeStr_6550[48] = WindowController;
            _SafeStr_6550[49] = WindowController;
            _SafeStr_6550[60] = ButtonController;
            _SafeStr_6550[61] = ButtonController;
            _SafeStr_6550[67] = SelectableButtonController;
            _SafeStr_6550[68] = SelectableButtonController;
            _SafeStr_6550[69] = SelectableButtonController;
            _SafeStr_6550[21] = BitmapWrapperController;
            _SafeStr_6550[70] = CheckBoxController;
            _SafeStr_6550[4] = ContainerController;
            _SafeStr_6550[41] = ContainerButtonController;
            _SafeStr_6550[72] = CloseButtonController;
            _SafeStr_6550[20] = DisplayObjectWrapperController;
            _SafeStr_6550[76] = ScrollBarLiftController;
            _SafeStr_6550[102] = DropMenuController;
            _SafeStr_6550[103] = DropMenuItemController;
            _SafeStr_6550[105] = DropListController;
            _SafeStr_6550[106] = DropListItemController;
            _SafeStr_6550[15] = FormattedTextController;
            _SafeStr_6550[35] = FrameController;
            _SafeStr_6550[6] = HeaderController;
            _SafeStr_6550[11] = HTMLTextController;
            _SafeStr_6550[1] = IconController;
            _SafeStr_6550[79] = IconButtonController;
            _SafeStr_6550[50] = ItemListController;
            _SafeStr_6550[51] = ItemListController;
            _SafeStr_6550[50] = ItemListController;
            _SafeStr_6550[52] = ItemGridController;
            _SafeStr_6550[54] = ItemGridController;
            _SafeStr_6550[53] = ItemGridController;
            _SafeStr_6550[12] = TextLabelController;
            _SafeStr_6550[14] = TextLinkController;
            _SafeStr_6550[78] = PasswordFieldController;
            _SafeStr_6550[71] = RadioButtonController;
            _SafeStr_6550[5] = RegionController;
            _SafeStr_6550[120] = ScalerController;
            _SafeStr_6550[130] = ScrollBarController;
            _SafeStr_6550[131] = ScrollBarController;
            _SafeStr_6550[139] = ButtonController;
            _SafeStr_6550[137] = ButtonController;
            _SafeStr_6550[138] = ButtonController;
            _SafeStr_6550[136] = ButtonController;
            _SafeStr_6550[132] = ScrollBarLiftController;
            _SafeStr_6550[133] = ScrollBarLiftController;
            _SafeStr_6550[134] = WindowController;
            _SafeStr_6550[135] = WindowController;
            _SafeStr_6550[56] = ScrollableItemListWindow;
            _SafeStr_6550[140] = ScrollableItemGridWindow;
            _SafeStr_6550[42] = SelectorController;
            _SafeStr_6550[43] = SelectorListController;
            _SafeStr_6550[23] = StaticBitmapWrapperController;
            _SafeStr_6550[93] = TabButtonController;
            _SafeStr_6550[94] = TabContainerButtonController;
            _SafeStr_6550[90] = ContainerController;
            _SafeStr_6550[91] = TabContextController;
            _SafeStr_6550[92] = SelectorListController;
            _SafeStr_6550[10] = TextController;
            _SafeStr_6550[77] = TextFieldController;
            _SafeStr_6550[8] = ToolTipController;
            _SafeStr_6550[16] = WidgetWindowController;
         }
      }
      
      public static function getWindowClassByType(param1:uint) : Class
      {
         return _SafeStr_6550[param1];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6550 = "_-5C"
 */
