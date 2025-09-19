.class Lio/rong/imkit/menu/InputSubMenu$1;
.super Ljava/lang/Object;
.source "InputSubMenu.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/menu/InputSubMenu;->setupSubMenus(Landroid/view/ViewGroup;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/menu/InputSubMenu;


# direct methods
.method constructor <init>(Lio/rong/imkit/menu/InputSubMenu;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lio/rong/imkit/menu/InputSubMenu$1;->this$0:Lio/rong/imkit/menu/InputSubMenu;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 70
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 71
    iget-object v0, p0, Lio/rong/imkit/menu/InputSubMenu$1;->this$0:Lio/rong/imkit/menu/InputSubMenu;

    iget-object v0, v0, Lio/rong/imkit/menu/InputSubMenu;->mOnClickListener:Lio/rong/imkit/menu/ISubMenuItemClickListener;

    invoke-interface {v0, p1}, Lio/rong/imkit/menu/ISubMenuItemClickListener;->onClick(I)V

    .line 72
    iget-object p1, p0, Lio/rong/imkit/menu/InputSubMenu$1;->this$0:Lio/rong/imkit/menu/InputSubMenu;

    iget-object p1, p1, Lio/rong/imkit/menu/InputSubMenu;->mPopupWindow:Landroid/widget/PopupWindow;

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    return-void
.end method
