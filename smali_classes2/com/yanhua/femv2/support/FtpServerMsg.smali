.class public Lcom/yanhua/femv2/support/FtpServerMsg;
.super Ljava/lang/Object;
.source "FtpServerMsg.java"


# static fields
.field public static final FTP_SERVER_CTRL_GET_STATUS:I = 0x4

.field public static final FTP_SERVER_CTRL_RESUME:I = 0x3

.field public static final FTP_SERVER_CTRL_START:I = 0x1

.field public static final FTP_SERVER_CTRL_STOP:I = 0x0

.field public static final FTP_SERVER_CTRL_SUSPEND:I = 0x2

.field public static final FTP_SERVER_STATE_INVALIDATE:I = -0x1

.field public static final FTP_SERVER_STATE_RESUME:I = 0x3

.field public static final FTP_SERVER_STATE_STARTED:I = 0x1

.field public static final FTP_SERVER_STATE_STOPPED:I = 0x0

.field public static final FTP_SERVER_STATE_SUSPEND:I = 0x2


# instance fields
.field private bindAddress:Ljava/lang/String;

.field private bindPort:I

.field private fromServer:Z

.field private rootPath:Ljava/lang/String;

.field serverCtrl:I

.field serverStatus:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getBindAddress()Ljava/lang/String;
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpServerMsg;->bindAddress:Ljava/lang/String;

    return-object v0
.end method

.method public getBindPort()I
    .locals 1

    .line 59
    iget v0, p0, Lcom/yanhua/femv2/support/FtpServerMsg;->bindPort:I

    return v0
.end method

.method public getRootPath()Ljava/lang/String;
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpServerMsg;->rootPath:Ljava/lang/String;

    return-object v0
.end method

.method public getServerCtrl()I
    .locals 1

    .line 51
    iget v0, p0, Lcom/yanhua/femv2/support/FtpServerMsg;->serverCtrl:I

    return v0
.end method

.method public getServerStatus()I
    .locals 1

    .line 43
    iget v0, p0, Lcom/yanhua/femv2/support/FtpServerMsg;->serverStatus:I

    return v0
.end method

.method public isFromServer()Z
    .locals 1

    .line 35
    iget-boolean v0, p0, Lcom/yanhua/femv2/support/FtpServerMsg;->fromServer:Z

    return v0
.end method

.method public setBindAddress(Ljava/lang/String;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/yanhua/femv2/support/FtpServerMsg;->bindAddress:Ljava/lang/String;

    return-void
.end method

.method public setBindPort(I)V
    .locals 0

    .line 63
    iput p1, p0, Lcom/yanhua/femv2/support/FtpServerMsg;->bindPort:I

    return-void
.end method

.method public setFromServer(Z)V
    .locals 0

    .line 39
    iput-boolean p1, p0, Lcom/yanhua/femv2/support/FtpServerMsg;->fromServer:Z

    return-void
.end method

.method public setRootPath(Ljava/lang/String;)V
    .locals 0

    .line 79
    iput-object p1, p0, Lcom/yanhua/femv2/support/FtpServerMsg;->rootPath:Ljava/lang/String;

    return-void
.end method

.method public setServerCtrl(I)V
    .locals 0

    .line 55
    iput p1, p0, Lcom/yanhua/femv2/support/FtpServerMsg;->serverCtrl:I

    return-void
.end method

.method public setServerStatus(I)V
    .locals 0

    .line 47
    iput p1, p0, Lcom/yanhua/femv2/support/FtpServerMsg;->serverStatus:I

    return-void
.end method
