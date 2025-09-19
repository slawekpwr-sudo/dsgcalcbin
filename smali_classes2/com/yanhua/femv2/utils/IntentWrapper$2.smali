.class Lcom/yanhua/femv2/utils/IntentWrapper$2;
.super Ljava/lang/Object;
.source "IntentWrapper.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnSureClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/utils/IntentWrapper;->showDialog(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/femv2/utils/IntentWrapper;Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$iw:Lcom/yanhua/femv2/utils/IntentWrapper;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/utils/IntentWrapper;Landroid/app/Activity;)V
    .locals 0

    .line 427
    iput-object p1, p0, Lcom/yanhua/femv2/utils/IntentWrapper$2;->val$iw:Lcom/yanhua/femv2/utils/IntentWrapper;

    iput-object p2, p0, Lcom/yanhua/femv2/utils/IntentWrapper$2;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSureClick(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;I)V
    .locals 1

    .line 430
    iget-object p2, p0, Lcom/yanhua/femv2/utils/IntentWrapper$2;->val$iw:Lcom/yanhua/femv2/utils/IntentWrapper;

    iget-object v0, p0, Lcom/yanhua/femv2/utils/IntentWrapper$2;->val$a:Landroid/app/Activity;

    invoke-virtual {p2, v0}, Lcom/yanhua/femv2/utils/IntentWrapper;->startActivitySafely(Landroid/app/Activity;)V

    .line 431
    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->dismiss()V

    return-void
.end method
