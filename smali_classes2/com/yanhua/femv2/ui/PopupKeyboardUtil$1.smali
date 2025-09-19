.class Lcom/yanhua/femv2/ui/PopupKeyboardUtil$1;
.super Ljava/lang/Object;
.source "PopupKeyboardUtil.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/ui/PopupKeyboardUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/PopupKeyboardUtil;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/PopupKeyboardUtil;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil$1;->this$0:Lcom/yanhua/femv2/ui/PopupKeyboardUtil;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 75
    iget-object p1, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil$1;->this$0:Lcom/yanhua/femv2/ui/PopupKeyboardUtil;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->showSoftKeyboard()V

    goto :goto_0

    .line 77
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil$1;->this$0:Lcom/yanhua/femv2/ui/PopupKeyboardUtil;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->hideSoftKeyboard()V

    :goto_0
    return-void
.end method
