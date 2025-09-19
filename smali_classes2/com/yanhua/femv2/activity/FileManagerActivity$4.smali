.class Lcom/yanhua/femv2/activity/FileManagerActivity$4;
.super Ljava/lang/Object;
.source "FileManagerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    .line 331
    iput-object p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$4;->this$0:Lcom/yanhua/femv2/activity/FileManagerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 334
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$4;->this$0:Lcom/yanhua/femv2/activity/FileManagerActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/FileManagerActivity;->access$900(Lcom/yanhua/femv2/activity/FileManagerActivity;)Landroid/widget/HorizontalScrollView;

    move-result-object v0

    const/16 v1, 0x42

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->fullScroll(I)Z

    return-void
.end method
