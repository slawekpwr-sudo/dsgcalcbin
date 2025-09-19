.class Lcom/yanhua/femv2/utils/IntentWrapper$1;
.super Ljava/lang/Object;
.source "IntentWrapper.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnNegativeClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/utils/IntentWrapper;->showDialog(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/femv2/utils/IntentWrapper;Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 434
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cancel(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;)V
    .locals 0

    .line 437
    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->dismiss()V

    return-void
.end method
