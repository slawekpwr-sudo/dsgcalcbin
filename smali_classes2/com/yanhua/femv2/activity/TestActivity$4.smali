.class Lcom/yanhua/femv2/activity/TestActivity$4;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "TestActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/TestActivity;->onCreateSocketWiFiOr4G(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/TestActivity;

.field final synthetic val$connectivityManager2:Landroid/net/ConnectivityManager;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/TestActivity;Landroid/net/ConnectivityManager;)V
    .locals 0

    .line 254
    iput-object p1, p0, Lcom/yanhua/femv2/activity/TestActivity$4;->this$0:Lcom/yanhua/femv2/activity/TestActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/TestActivity$4;->val$connectivityManager2:Landroid/net/ConnectivityManager;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAvailable(Landroid/net/Network;)V
    .locals 5

    .line 264
    invoke-super {p0, p1}, Landroid/net/ConnectivityManager$NetworkCallback;->onAvailable(Landroid/net/Network;)V

    .line 265
    iget-object p1, p0, Lcom/yanhua/femv2/activity/TestActivity$4;->this$0:Lcom/yanhua/femv2/activity/TestActivity;

    const-string v0, "\u624b\u673a\u7f51\u7edc\u53ef\u7528"

    invoke-static {p1, v0}, Lcom/yanhua/femv2/activity/TestActivity;->access$000(Lcom/yanhua/femv2/activity/TestActivity;Ljava/lang/String;)V

    const-string p1, "test"

    const-string v0, "\u5df2\u6839\u636e\u529f\u80fd\u548c\u4f20\u8f93\u7c7b\u578b\u627e\u5230\u5408\u9002\u7684\u7f51\u7edc"

    .line 266
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 272
    :try_start_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/TestActivity$4;->this$0:Lcom/yanhua/femv2/activity/TestActivity;

    const-string v0, "===========\u5f00\u59cb\u8fde\u63a5\u8fdc\u7a0b\u670d\u52a1\u5668==========="

    invoke-static {p1, v0}, Lcom/yanhua/femv2/activity/TestActivity;->access$000(Lcom/yanhua/femv2/activity/TestActivity;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_8

    const/4 p1, 0x0

    .line 276
    :try_start_1
    new-instance v0, Ljava/net/Socket;

    const-string v1, "101.201.221.206"

    const/16 v2, 0x1772

    invoke-direct {v0, v1, v2}, Ljava/net/Socket;-><init>(Ljava/lang/String;I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 277
    :try_start_2
    iget-object v1, p0, Lcom/yanhua/femv2/activity/TestActivity$4;->this$0:Lcom/yanhua/femv2/activity/TestActivity;

    const-string v2, "\u8fde\u63a5\u8fdc\u7a0b\u670d\u52a1\u5668\u6210\u529f."

    invoke-static {v1, v2}, Lcom/yanhua/femv2/activity/TestActivity;->access$000(Lcom/yanhua/femv2/activity/TestActivity;Ljava/lang/String;)V

    .line 278
    invoke-virtual {v0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1

    const-string v1, "123456789"

    .line 279
    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/OutputStream;->write([B)V

    .line 280
    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V

    .line 281
    iget-object v1, p0, Lcom/yanhua/femv2/activity/TestActivity$4;->this$0:Lcom/yanhua/femv2/activity/TestActivity;

    const-string v2, "\u53d1\u9001\u6570\u636e\u5230\u8fde\u63a5\u8fdc\u7a0b\u670d\u52a1\u5668\u6210\u529f."

    invoke-static {v1, v2}, Lcom/yanhua/femv2/activity/TestActivity;->access$000(Lcom/yanhua/femv2/activity/TestActivity;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz p1, :cond_0

    .line 288
    :try_start_3
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_8

    goto :goto_0

    :catch_0
    move-exception p1

    .line 290
    :try_start_4
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_8

    .line 295
    :cond_0
    :goto_0
    :try_start_5
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_8

    goto :goto_4

    :catch_1
    move-exception p1

    .line 297
    :goto_1
    :try_start_6
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_8

    goto :goto_4

    :catch_2
    move-exception v1

    goto :goto_2

    :catchall_0
    move-exception v1

    move-object v0, p1

    goto :goto_5

    :catch_3
    move-exception v1

    move-object v0, p1

    .line 283
    :goto_2
    :try_start_7
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 284
    iget-object v2, p0, Lcom/yanhua/femv2/activity/TestActivity$4;->this$0:Lcom/yanhua/femv2/activity/TestActivity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u8fde\u63a5\u8fde\u63a5\u8fdc\u7a0b\u670d\u52a1\u5668\u5931\u8d25:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/yanhua/femv2/activity/TestActivity;->access$000(Lcom/yanhua/femv2/activity/TestActivity;Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    if-eqz p1, :cond_1

    .line 288
    :try_start_8
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_4
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_8

    goto :goto_3

    :catch_4
    move-exception p1

    .line 290
    :try_start_9
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_8

    :cond_1
    :goto_3
    if-eqz v0, :cond_2

    .line 295
    :try_start_a
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_5
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_8

    goto :goto_4

    :catch_5
    move-exception p1

    goto :goto_1

    .line 301
    :cond_2
    :goto_4
    :try_start_b
    iget-object p1, p0, Lcom/yanhua/femv2/activity/TestActivity$4;->this$0:Lcom/yanhua/femv2/activity/TestActivity;

    const-string v0, "===========\u65ad\u5f00\u8fdc\u7a0b\u670d\u52a1\u5668\u7684\u8fde\u63a5==========="

    invoke-static {p1, v0}, Lcom/yanhua/femv2/activity/TestActivity;->access$000(Lcom/yanhua/femv2/activity/TestActivity;Ljava/lang/String;)V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_8

    goto :goto_8

    :catchall_1
    move-exception v1

    :goto_5
    if-eqz p1, :cond_3

    .line 288
    :try_start_c
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_6
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_8

    goto :goto_6

    :catch_6
    move-exception p1

    .line 290
    :try_start_d
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_8

    :cond_3
    :goto_6
    if-eqz v0, :cond_4

    .line 295
    :try_start_e
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_7
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_8

    goto :goto_7

    :catch_7
    move-exception p1

    .line 297
    :try_start_f
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 300
    :cond_4
    :goto_7
    throw v1
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_8

    :catch_8
    move-exception p1

    .line 303
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 311
    :goto_8
    iget-object p1, p0, Lcom/yanhua/femv2/activity/TestActivity$4;->val$connectivityManager2:Landroid/net/ConnectivityManager;

    invoke-virtual {p1, p0}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    return-void
.end method

.method public onCapabilitiesChanged(Landroid/net/Network;Landroid/net/NetworkCapabilities;)V
    .locals 0

    .line 332
    invoke-super {p0, p1, p2}, Landroid/net/ConnectivityManager$NetworkCallback;->onCapabilitiesChanged(Landroid/net/Network;Landroid/net/NetworkCapabilities;)V

    return-void
.end method

.method public onLinkPropertiesChanged(Landroid/net/Network;Landroid/net/LinkProperties;)V
    .locals 0

    .line 337
    invoke-super {p0, p1, p2}, Landroid/net/ConnectivityManager$NetworkCallback;->onLinkPropertiesChanged(Landroid/net/Network;Landroid/net/LinkProperties;)V

    return-void
.end method

.method public onLosing(Landroid/net/Network;I)V
    .locals 0

    .line 322
    invoke-super {p0, p1, p2}, Landroid/net/ConnectivityManager$NetworkCallback;->onLosing(Landroid/net/Network;I)V

    return-void
.end method

.method public onLost(Landroid/net/Network;)V
    .locals 0

    .line 327
    invoke-super {p0, p1}, Landroid/net/ConnectivityManager$NetworkCallback;->onLost(Landroid/net/Network;)V

    return-void
.end method

.method public onUnavailable()V
    .locals 2

    .line 316
    invoke-super {p0}, Landroid/net/ConnectivityManager$NetworkCallback;->onUnavailable()V

    .line 317
    iget-object v0, p0, Lcom/yanhua/femv2/activity/TestActivity$4;->this$0:Lcom/yanhua/femv2/activity/TestActivity;

    const-string v1, "\u624b\u673a\u7f51\u7edc\u4e0d\u53ef\u7528"

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/TestActivity;->access$000(Lcom/yanhua/femv2/activity/TestActivity;Ljava/lang/String;)V

    return-void
.end method
