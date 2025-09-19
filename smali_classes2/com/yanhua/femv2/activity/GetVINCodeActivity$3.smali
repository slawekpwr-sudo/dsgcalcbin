.class Lcom/yanhua/femv2/activity/GetVINCodeActivity$3;
.super Ljava/lang/Object;
.source "GetVINCodeActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/GetVINCodeActivity;->showSheet()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/GetVINCodeActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/GetVINCodeActivity;)V
    .locals 0

    .line 155
    iput-object p1, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity$3;->this$0:Lcom/yanhua/femv2/activity/GetVINCodeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 158
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v0, "image/*"

    .line 159
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "android.intent.action.GET_CONTENT"

    .line 160
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, ""

    .line 161
    invoke-static {p1, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    .line 162
    iget-object v0, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity$3;->this$0:Lcom/yanhua/femv2/activity/GetVINCodeActivity;

    const/16 v1, 0x4002

    invoke-virtual {v0, p1, v1}, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 163
    iget-object p1, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity$3;->this$0:Lcom/yanhua/femv2/activity/GetVINCodeActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->access$100(Lcom/yanhua/femv2/activity/GetVINCodeActivity;)Lcom/yanhua/femv2/ui/ActionSheet;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/ActionSheet;->dismiss()V

    return-void
.end method
