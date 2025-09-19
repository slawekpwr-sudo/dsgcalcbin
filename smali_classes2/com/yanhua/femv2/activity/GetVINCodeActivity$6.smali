.class Lcom/yanhua/femv2/activity/GetVINCodeActivity$6;
.super Ljava/lang/Object;
.source "GetVINCodeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/GetVINCodeActivity;->getvincodenew()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/GetVINCodeActivity;

.field final synthetic val$vin:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/GetVINCodeActivity;Ljava/lang/String;)V
    .locals 0

    .line 289
    iput-object p1, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity$6;->this$0:Lcom/yanhua/femv2/activity/GetVINCodeActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity$6;->val$vin:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 292
    iget-object v0, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity$6;->this$0:Lcom/yanhua/femv2/activity/GetVINCodeActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->edt_aivnum_1:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity$6;->val$vin:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 293
    iget-object v0, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity$6;->this$0:Lcom/yanhua/femv2/activity/GetVINCodeActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->dismissProcessState()V

    return-void
.end method
