.class Lcom/yanhua/femv2/activity/FileManagerActivity$3;
.super Ljava/lang/Object;
.source "FileManagerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/FileManagerActivity;->setDirLs(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/FileManagerActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/FileManagerActivity;)V
    .locals 0

    .line 312
    iput-object p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$3;->this$0:Lcom/yanhua/femv2/activity/FileManagerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 315
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 316
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$3;->this$0:Lcom/yanhua/femv2/activity/FileManagerActivity;

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/FileManagerActivity;->access$202(Lcom/yanhua/femv2/activity/FileManagerActivity;Ljava/io/File;)Ljava/io/File;

    .line 318
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$3;->this$0:Lcom/yanhua/femv2/activity/FileManagerActivity;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/activity/FileManagerActivity;->access$400(Lcom/yanhua/femv2/activity/FileManagerActivity;Ljava/lang/String;)V

    .line 319
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$3;->this$0:Lcom/yanhua/femv2/activity/FileManagerActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/FileManagerActivity;->access$500(Lcom/yanhua/femv2/activity/FileManagerActivity;)V

    return-void
.end method
