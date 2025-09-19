.class Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1$2;
.super Ljava/lang/Object;
.source "AuthorizationAddActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1;

.field final synthetic val$aa:Ljava/lang/String;

.field final synthetic val$resulstate:I


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1;Ljava/lang/String;I)V
    .locals 0

    .line 115
    iput-object p1, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1$2;->this$1:Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1$2;->val$aa:Ljava/lang/String;

    iput p3, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1$2;->val$resulstate:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 118
    iget-object v0, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1$2;->this$1:Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1;->this$0:Lcom/yanhua/femv2/activity/AuthorizationAddActivity;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1$2;->val$aa:Ljava/lang/String;

    iget v2, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1$2;->val$resulstate:I

    invoke-static {v0, v1, v2}, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->access$200(Lcom/yanhua/femv2/activity/AuthorizationAddActivity;Ljava/lang/String;I)V

    return-void
.end method
