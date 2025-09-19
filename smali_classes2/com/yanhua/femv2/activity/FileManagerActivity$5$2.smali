.class Lcom/yanhua/femv2/activity/FileManagerActivity$5$2;
.super Ljava/lang/Object;
.source "FileManagerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/FileManagerActivity$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/FileManagerActivity$5;

.field final synthetic val$result:[Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/FileManagerActivity$5;[Ljava/io/File;)V
    .locals 0

    .line 381
    iput-object p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$5$2;->this$1:Lcom/yanhua/femv2/activity/FileManagerActivity$5;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$5$2;->val$result:[Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 384
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$5$2;->this$1:Lcom/yanhua/femv2/activity/FileManagerActivity$5;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/FileManagerActivity$5;->this$0:Lcom/yanhua/femv2/activity/FileManagerActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/FileManagerActivity;->access$300(Lcom/yanhua/femv2/activity/FileManagerActivity;)Lcom/yanhua/femv2/adapter/FileManagerAdapter;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$5$2;->val$result:[Ljava/io/File;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/adapter/FileManagerAdapter;->setFileList([Ljava/io/File;)V

    .line 385
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$5$2;->this$1:Lcom/yanhua/femv2/activity/FileManagerActivity$5;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/FileManagerActivity$5;->this$0:Lcom/yanhua/femv2/activity/FileManagerActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/FileManagerActivity;->access$1100(Lcom/yanhua/femv2/activity/FileManagerActivity;)V

    .line 386
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$5$2;->this$1:Lcom/yanhua/femv2/activity/FileManagerActivity$5;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/FileManagerActivity$5;->this$0:Lcom/yanhua/femv2/activity/FileManagerActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/FileManagerActivity;->access$1200(Lcom/yanhua/femv2/activity/FileManagerActivity;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
