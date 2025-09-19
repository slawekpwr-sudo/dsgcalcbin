.class public Lcom/yanhua/femv2/device/udp/UDPProcessor;
.super Ljava/lang/Object;
.source "UDPProcessor.java"

# interfaces
.implements Lcom/yanhua/femv2/device/business/DownloadLicense$DownloadLicenseListener;
.implements Lcom/yanhua/femv2/common/INetStateInterface;
.implements Lcom/my/timer/MyTimer$TimeoutCallback;
.implements Lcom/yanhua/femv2/acdp2tcp/Controller$CurrentConnectModeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/device/udp/UDPProcessor$UDPProcessorFactory;
    }
.end annotation


# static fields
.field private static final BIND_DATA:[B

.field private static final BIND_INTERVAL:I = 0xbb8

.field private static final BIND_MAX_COUNT:I = 0xa

.field private static final BIND_TIMEOUT:I = 0x1e

.field private static final BIND_TIMER_ID:J = 0x75bcd15L

.field private static final CHECKVERSION_DATA:[B

.field private static final CODE_INTERVAL:I = 0x3e8

.field private static final DEV_CODE_BUF_SIZE:I = 0x100

.field private static final DEV_CODE_MAX_SEND_COUNT:I = 0x14

.field public static final DEV_ID_KEY:Ljava/lang/String; = "devIdKey"

.field public static final DEV_NOT_FOUND_KEY:Ljava/lang/String; = "dev_not_found_key"

.field private static final DEV_VERSION_D_LEN:I = 0x9

.field private static final DEV_VERSION_FLAG:B = -0x50t

.field private static final DEV_VERSION_FPGA_LEN:I = 0x3

.field private static final DEV_VERSION_LEN:I = 0xd

.field private static final GET_CODE_DATA:[B

.field public static final LAST_DEV_ID_KEY:Ljava/lang/String; = "lastDevIdKey"

.field public static final LAST_DEV_IP_KEY:Ljava/lang/String; = "lastDevIPKey"

.field private static final MARK:B = -0x2ft

.field private static final MAX_RECV_BUF_POOL_SIZE:I = 0x14

.field private static final MAX_SCAN_ALIVE_TIME:I = 0x1b58

.field private static final PORT:I = 0x1771

.field private static final RECV_BUF_SIZE:I = 0x200

.field private static final RESET_DATA:[B

.field private static final SCAN_2_INTERVAL:I = 0x96

.field public static SCAN_ADDR_HOSTPOT:Ljava/lang/String; = null

.field private static final SCAN_ADDR_WIFI:Ljava/lang/String; = "255.255.255.255"

.field private static final SCAN_DATA:[B

.field private static final SCAN_INTERVAL:I = 0x3e8

.field private static final SEND_CMD_BIND:I = 0x1

.field private static final SEND_CMD_CHECKVERSION:I = 0x5

.field private static final SEND_CMD_CODE:I = 0x4

.field private static final SEND_CMD_RESET:I = 0x3

.field private static final SEND_CMD_SCAN:I = 0x0

.field private static final SEND_CMD_UNBIND:I = 0x2

.field private static final SEND_INTERVAL:I = 0xbb8

.field public static final TAG:Ljava/lang/String;

.field public static final UDP_DEV_BIND_EVENT:Ljava/lang/String; = "udp_dev_bind_event"

.field public static final UDP_DEV_BIND_NAME_KEY:Ljava/lang/String; = "udp_dev_bind_name_key"

.field public static final UDP_DEV_BIND_SIGNAL_KEY:Ljava/lang/String; = "udp_dev_bind_signal_key"

.field public static final UDP_DEV_BIND_STATE_KEY:Ljava/lang/String; = "udp_dev_bind_state_key"

.field public static final UDP_DEV_DISCOVER_EVENT:Ljava/lang/String; = "udp_dev_discover_event"

.field public static final UDP_DEV_DISCOVER_KEY:Ljava/lang/String; = "udp_dev_discover_key"

.field public static final UDP_DEV_GET_CODE_EVENT:Ljava/lang/String; = "udp_dev_get_code_event"

.field public static final UDP_DEV_GET_CODE_KEY:Ljava/lang/String; = "udp_dev_get_code_key"

.field public static final UDP_DEV_LOST_EVENT:Ljava/lang/String; = "udp_dev__event"

.field public static final UDP_DEV_UNBIND_EVENT:Ljava/lang/String; = "udp_dev_unbind_event"

.field public static final UDP_DEV_UNNORMAL_RESET_EVENT:Ljava/lang/String; = "udp_dev_unnormal_reset_event"

.field private static final UNBIND_DATA:[B

.field private static currentBindDevName:Ljava/lang/String;

.field private static currentCmd:I

.field private static deviceAddr:Ljava/lang/String;

.field private static isshowlog:Z

.field public static mACDP2SerialBind:Z

.field private static mExecutorService:Ljava/util/concurrent/ExecutorService;

.field public static mLastBindAddr:Ljava/lang/String;

.field private static final mNetStateLock:Ljava/lang/Object;

.field private static mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

.field private static final recvBufPool:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "[B>;"
        }
    .end annotation
.end field


# instance fields
.field private final DEVICEID_START_POSITION:I

.field private final DEVICE_LEN:I

.field private final DEVICE_NAME_TYPE_POSITION:I

.field private final DEVNAME_LEN:I

.field private final DEVNAME_START_POSITION:I

.field private final DTC_LEN:I

.field private final DTC_START_POSITION:I

.field private final IP_END_POSITION:I

.field private final IP_START_POSITION:I

.field private final LOAD_DEV_STATUS_LEN:I

.field private final LOAD_DEV_STATUS_POSITION:I

.field private MACADDRESS:Ljava/lang/String;

.field private final MAC_LEN:I

.field private final MAC_START_POSITION:I

.field private final PORT_LEN:I

.field private final PORT_START_POSITION:I

.field private final RANDOM14B_LEN:I

.field private final RANDOM14B_START_POSITION:I

.field private final SIGNAL_BIND_LEN:I

.field private final SIGNAL_BIND_START_POSITION:I

.field private final SIGNAL_LEN:I

.field private final SIGNAL_START_POSITION:I

.field private final STM8_LEN:I

.field private final STM8_START_POSITION:I

.field private final TYPE_NAME_LEN:I

.field private final VERSION_LEN:I

.field private final VERSION_START_POSITION:I

.field private final VOLATGE_BIND_LEN:I

.field private final VOLTAGE_BIND_START_POSITION:I

.field private final VOLTAGE_LEN:I

.field private final VOLTAGE_START_POSITION:I

.field private final _3GMODE_LEN:I

.field private final _3GMODE_START_POSITION:I

.field private argsData:[B

.field public bindDevCount:I

.field private devCodeSendCount:I

.field private df:Ljava/text/DecimalFormat;

.field private isBindTimerStart:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private isFinish:Z

.field isFirstSendTimeTotcp6003:Z

.field private isGetCode:Z

.field private isInBuiness:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private isNetEnable:Z

.field private isRuning:Z

.field private isSocketValidate:Z

.field isinittcp6003:Z

.field public keepLiveFrame:Z

.field private lastBindDevId:Ljava/lang/String;

.field private mDevInfoMap:Ljava/util/concurrent/ConcurrentMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentMap<",
            "Ljava/lang/String;",
            "Lcom/yanhua/femv2/device/mode/DeviceInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mInputStream_6003:Ljava/io/InputStream;

.field private mIsUpdatingLicense:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mOutputStream_6003:Ljava/io/OutputStream;

.field private mReceiveRunnable_6003:Ljava/lang/Runnable;

.field private mRecvThread:Ljava/lang/Thread;

.field private mRecvTimeoutTcp:I

.field private mSendRunnable_6003:Ljava/lang/Runnable;

.field private mSendThread:Ljava/lang/Thread;

.field private mServerPort_6003:I

.field private mSocket:Ljava/net/DatagramSocket;

.field private mSocket_6003:Ljava/net/Socket;

.field private macBytes:[B

.field public needBindDeviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

.field private recvQueue:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "[B>;"
        }
    .end annotation
.end field

.field private recvQueue_6003:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "[B>;"
        }
    .end annotation
.end field

.field private sendQueue:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "Ljava/net/DatagramPacket;",
            ">;"
        }
    .end annotation
.end field

.field private timer:Lcom/my/timer/MyTimer;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 97
    const-class v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v0, ""

    .line 221
    sput-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mLastBindAddr:Ljava/lang/String;

    .line 224
    sput-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->currentBindDevName:Ljava/lang/String;

    const/16 v1, 0x1b

    new-array v1, v1, [B

    .line 238
    fill-array-data v1, :array_0

    sput-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->SCAN_DATA:[B

    const/4 v1, 0x5

    new-array v1, v1, [B

    .line 241
    fill-array-data v1, :array_1

    sput-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->BIND_DATA:[B

    const/16 v1, 0xb

    new-array v1, v1, [B

    .line 243
    fill-array-data v1, :array_2

    sput-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->UNBIND_DATA:[B

    const/4 v1, 0x4

    new-array v2, v1, [B

    .line 245
    fill-array-data v2, :array_3

    sput-object v2, Lcom/yanhua/femv2/device/udp/UDPProcessor;->GET_CODE_DATA:[B

    new-array v1, v1, [B

    .line 247
    fill-array-data v1, :array_4

    sput-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->RESET_DATA:[B

    const/16 v1, 0x26

    new-array v1, v1, [B

    .line 250
    fill-array-data v1, :array_5

    sput-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->CHECKVERSION_DATA:[B

    const/4 v1, 0x0

    .line 253
    sput v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->currentCmd:I

    const-string v2, "192.168.43.255"

    .line 258
    sput-object v2, Lcom/yanhua/femv2/device/udp/UDPProcessor;->SCAN_ADDR_HOSTPOT:Ljava/lang/String;

    .line 260
    sput-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->deviceAddr:Ljava/lang/String;

    .line 274
    new-instance v0, Ljava/util/ArrayList;

    const/16 v2, 0x14

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    sput-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->recvBufPool:Ljava/util/ArrayList;

    .line 309
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mNetStateLock:Ljava/lang/Object;

    .line 310
    sput-boolean v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isshowlog:Z

    const/4 v0, 0x1

    .line 315
    sput-boolean v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mACDP2SerialBind:Z

    return-void

    nop

    :array_0
    .array-data 1
        -0x2ft
        0x0t
        0x18t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data

    :array_1
    .array-data 1
        -0x2ft
        0x0t
        0xet
        0x2t
        0x0t
    .end array-data

    nop

    :array_2
    .array-data 1
        -0x2ft
        0x0t
        0x8t
        0x2t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data

    :array_3
    .array-data 1
        -0x2ft
        0x1t
        0x1t
        0x5t
    .end array-data

    :array_4
    .array-data 1
        -0x2ft
        0x0t
        0x1t
        -0x1t
    .end array-data

    :array_5
    .array-data 1
        -0x5bt
        0x5at
        0x0t
        0x1at
        -0x2ft
        0x0t
        0x18t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x11t
        0xat
        0x10t
        0xct
        0x30t
        0x14t
        -0x7et
    .end array-data
.end method

.method private constructor <init>()V
    .locals 6

    .line 485
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x9

    .line 134
    iput v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->IP_START_POSITION:I

    const/16 v1, 0xc

    .line 135
    iput v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->IP_END_POSITION:I

    const/16 v1, 0xd

    .line 136
    iput v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->PORT_START_POSITION:I

    const/4 v1, 0x2

    .line 137
    iput v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->PORT_LEN:I

    const/16 v2, 0xf

    .line 138
    iput v2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->DEVICEID_START_POSITION:I

    const/16 v3, 0x10

    .line 139
    iput v3, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->DEVICE_LEN:I

    const/16 v3, 0x1f

    .line 140
    iput v3, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->STM8_START_POSITION:I

    .line 141
    iput v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->STM8_LEN:I

    const/16 v4, 0x21

    .line 142
    iput v4, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->_3GMODE_START_POSITION:I

    const/4 v4, 0x1

    .line 143
    iput v4, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->_3GMODE_LEN:I

    const/16 v5, 0x22

    .line 144
    iput v5, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->VERSION_START_POSITION:I

    .line 145
    iput v4, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->VERSION_LEN:I

    const/16 v5, 0x23

    .line 146
    iput v5, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->DTC_START_POSITION:I

    .line 147
    iput v4, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->DTC_LEN:I

    const/16 v5, 0x24

    .line 148
    iput v5, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->VOLTAGE_START_POSITION:I

    .line 149
    iput v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->VOLTAGE_LEN:I

    const/16 v5, 0x26

    .line 150
    iput v5, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->DEVNAME_START_POSITION:I

    const/16 v5, 0x20

    .line 151
    iput v5, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->DEVNAME_LEN:I

    const/16 v5, 0x46

    .line 152
    iput v5, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->SIGNAL_START_POSITION:I

    .line 153
    iput v4, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->SIGNAL_LEN:I

    const/16 v5, 0x47

    .line 155
    iput v5, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->DEVICE_NAME_TYPE_POSITION:I

    .line 157
    iput v4, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TYPE_NAME_LEN:I

    .line 160
    iput v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->MAC_START_POSITION:I

    const/4 v0, 0x6

    .line 161
    iput v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->MAC_LEN:I

    .line 162
    iput v2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->VOLTAGE_BIND_START_POSITION:I

    .line 163
    iput v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->VOLATGE_BIND_LEN:I

    const/16 v0, 0x11

    .line 164
    iput v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->RANDOM14B_START_POSITION:I

    const/16 v0, 0xe

    .line 165
    iput v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->RANDOM14B_LEN:I

    .line 166
    iput v3, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->SIGNAL_BIND_START_POSITION:I

    .line 167
    iput v4, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->SIGNAL_BIND_LEN:I

    .line 170
    iput v3, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->LOAD_DEV_STATUS_POSITION:I

    .line 172
    iput v4, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->LOAD_DEV_STATUS_LEN:I

    const/16 v0, 0x1773

    .line 182
    iput v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mServerPort_6003:I

    const v0, 0x36ee80

    .line 187
    iput v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mRecvTimeoutTcp:I

    .line 215
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isInBuiness:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 217
    new-instance v0, Ljava/text/DecimalFormat;

    const-string v2, "0.0"

    invoke-direct {v0, v2}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->df:Ljava/text/DecimalFormat;

    const-string v0, ""

    .line 219
    iput-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->MACADDRESS:Ljava/lang/String;

    .line 225
    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mIsUpdatingLicense:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 262
    iput-boolean v4, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isNetEnable:Z

    .line 264
    iput-boolean v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isRuning:Z

    .line 266
    iput-boolean v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isFinish:Z

    .line 277
    new-instance v2, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v2}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->sendQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 278
    new-instance v2, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v2}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->recvQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 279
    new-instance v2, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v2}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->recvQueue_6003:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 282
    iput-boolean v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isSocketValidate:Z

    .line 290
    iput-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->lastBindDevId:Ljava/lang/String;

    .line 301
    iput-boolean v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isGetCode:Z

    const/4 v0, 0x0

    .line 305
    iput-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mRecvThread:Ljava/lang/Thread;

    .line 307
    iput-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mSendThread:Ljava/lang/Thread;

    .line 320
    iput-boolean v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->keepLiveFrame:Z

    .line 323
    iput v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->bindDevCount:I

    .line 1053
    iput-boolean v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isinittcp6003:Z

    .line 1054
    iput-boolean v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isFirstSendTimeTotcp6003:Z

    .line 486
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->init()V

    .line 487
    invoke-static {p0}, Lcom/yanhua/femv2/common/AppContext;->addNetStateListener(Lcom/yanhua/femv2/common/INetStateInterface;)V

    .line 488
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    const-string v1, "udpprocessor"

    invoke-virtual {v0, v1, p0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->registerCurrentConnectModeListener(Ljava/lang/String;Lcom/yanhua/femv2/acdp2tcp/Controller$CurrentConnectModeListener;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/yanhua/femv2/device/udp/UDPProcessor$1;)V
    .locals 0

    .line 94
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;-><init>()V

    return-void
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/device/udp/UDPProcessor;)V
    .locals 0

    .line 94
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->initSendThread()V

    return-void
.end method

.method static synthetic access$1000(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/util/concurrent/LinkedBlockingQueue;
    .locals 0

    .line 94
    iget-object p0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->recvQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/yanhua/femv2/device/udp/UDPProcessor;[B)V
    .locals 0

    .line 94
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->reuseRecvBuffer([B)V

    return-void
.end method

.method static synthetic access$1200(Lcom/yanhua/femv2/device/udp/UDPProcessor;)V
    .locals 0

    .line 94
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->generateCmd()V

    return-void
.end method

.method static synthetic access$1300()I
    .locals 1

    .line 94
    sget v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->currentCmd:I

    return v0
.end method

.method static synthetic access$1302(I)I
    .locals 0

    .line 94
    sput p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->currentCmd:I

    return p0
.end method

.method static synthetic access$1400(Lcom/yanhua/femv2/device/udp/UDPProcessor;J)V
    .locals 0

    .line 94
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->sleep(J)V

    return-void
.end method

.method static synthetic access$1500(Lcom/yanhua/femv2/device/udp/UDPProcessor;)V
    .locals 0

    .line 94
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->checkScanList()V

    return-void
.end method

.method static synthetic access$1600(Lcom/yanhua/femv2/device/udp/UDPProcessor;)V
    .locals 0

    .line 94
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->sendDiscoverBroadcast()V

    return-void
.end method

.method static synthetic access$1700(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 94
    iget-object p0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isBindTimerStart:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic access$1800(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Lcom/my/timer/MyTimer;
    .locals 0

    .line 94
    iget-object p0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->timer:Lcom/my/timer/MyTimer;

    return-object p0
.end method

.method static synthetic access$1900(Lcom/yanhua/femv2/device/udp/UDPProcessor;)I
    .locals 0

    .line 94
    iget p0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->devCodeSendCount:I

    return p0
.end method

.method static synthetic access$1908(Lcom/yanhua/femv2/device/udp/UDPProcessor;)I
    .locals 2

    .line 94
    iget v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->devCodeSendCount:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->devCodeSendCount:I

    return v0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/device/udp/UDPProcessor;)V
    .locals 0

    .line 94
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->initRecvThread()V

    return-void
.end method

.method static synthetic access$2000(Lcom/yanhua/femv2/device/udp/UDPProcessor;Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 0

    .line 94
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->sendAndroidBroadcast(Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic access$2100(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z
    .locals 0

    .line 94
    iget-boolean p0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isGetCode:Z

    return p0
.end method

.method static synthetic access$2200(Lcom/yanhua/femv2/device/udp/UDPProcessor;[B)V
    .locals 0

    .line 94
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->processData([B)V

    return-void
.end method

.method static synthetic access$2302(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 94
    sput-object p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->currentBindDevName:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$2400(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 94
    iget-object p0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mIsUpdatingLicense:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic access$2500(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/net/Socket;
    .locals 0

    .line 94
    iget-object p0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mSocket_6003:Ljava/net/Socket;

    return-object p0
.end method

.method static synthetic access$2600(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/io/InputStream;
    .locals 0

    .line 94
    iget-object p0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mInputStream_6003:Ljava/io/InputStream;

    return-object p0
.end method

.method static synthetic access$2700(Lcom/yanhua/femv2/device/udp/UDPProcessor;[BI)V
    .locals 0

    .line 94
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->parseScanDataacdp2([BI)V

    return-void
.end method

.method static synthetic access$2800(Lcom/yanhua/femv2/device/udp/UDPProcessor;)V
    .locals 0

    .line 94
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isTcp6003Timeout()V

    return-void
.end method

.method static synthetic access$2900(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/util/concurrent/LinkedBlockingQueue;
    .locals 0

    .line 94
    iget-object p0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->recvQueue_6003:Ljava/util/concurrent/LinkedBlockingQueue;

    return-object p0
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z
    .locals 0

    .line 94
    iget-boolean p0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isFinish:Z

    return p0
.end method

.method static synthetic access$3000(Lcom/yanhua/femv2/device/udp/UDPProcessor;)[B
    .locals 0

    .line 94
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->setRTCTimeData()[B

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3100(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/io/OutputStream;
    .locals 0

    .line 94
    iget-object p0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mOutputStream_6003:Ljava/io/OutputStream;

    return-object p0
.end method

.method static synthetic access$3200(Lcom/yanhua/femv2/device/udp/UDPProcessor;)[B
    .locals 0

    .line 94
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->getSCanData()[B

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z
    .locals 0

    .line 94
    iget-boolean p0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isRuning:Z

    return p0
.end method

.method static synthetic access$402(Lcom/yanhua/femv2/device/udp/UDPProcessor;Z)Z
    .locals 0

    .line 94
    iput-boolean p1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isRuning:Z

    return p1
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z
    .locals 0

    .line 94
    iget-boolean p0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isNetEnable:Z

    return p0
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/util/concurrent/LinkedBlockingQueue;
    .locals 0

    .line 94
    iget-object p0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->sendQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    return-object p0
.end method

.method static synthetic access$700(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/net/DatagramSocket;
    .locals 0

    .line 94
    iget-object p0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mSocket:Ljava/net/DatagramSocket;

    return-object p0
.end method

.method static synthetic access$800()Ljava/lang/Object;
    .locals 1

    .line 94
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mNetStateLock:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$900(Lcom/yanhua/femv2/device/udp/UDPProcessor;)[B
    .locals 0

    .line 94
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->getRecvBuffer()[B

    move-result-object p0

    return-object p0
.end method

.method private checkLoadLicenseFile(Lcom/yanhua/femv2/device/mode/DeviceInfo;)V
    .locals 2

    if-eqz p1, :cond_2

    .line 1011
    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->currentBindDevName:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1014
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mIsUpdatingLicense:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 1017
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/device/udp/UDPProcessor$6;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/device/udp/UDPProcessor$6;-><init>(Lcom/yanhua/femv2/device/udp/UDPProcessor;Lcom/yanhua/femv2/device/mode/DeviceInfo;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private checkScanList()V
    .locals 7

    .line 851
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mDevInfoMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 852
    iget-object v2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mDevInfoMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v2, v1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/device/mode/DeviceInfo;

    if-eqz v2, :cond_0

    .line 855
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getTime()J

    move-result-wide v5

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x1b58

    cmp-long v2, v3, v5

    if-lez v2, :cond_0

    .line 857
    :try_start_0
    iget-object v2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mDevInfoMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v2, v1}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 859
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 860
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mDevInfoMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->clear()V

    :cond_1
    return-void
.end method

.method private close()V
    .locals 0

    .line 1000
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->closeSocket()V

    return-void
.end method

.method private closeSocket()V
    .locals 1

    .line 1004
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mSocket:Ljava/net/DatagramSocket;

    if-eqz v0, :cond_0

    .line 1005
    invoke-virtual {v0}, Ljava/net/DatagramSocket;->close()V

    const/4 v0, 0x0

    .line 1006
    iput-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mSocket:Ljava/net/DatagramSocket;

    :cond_0
    return-void
.end method

.method private convertHexToString(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 1596
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1597
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    .line 1600
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-ge v2, v3, :cond_0

    add-int/lit8 v3, v2, 0x2

    .line 1603
    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x10

    .line 1605
    invoke-static {v2, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v2

    int-to-char v4, v2

    .line 1607
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1609
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move v2, v3

    goto :goto_0

    .line 1612
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private declared-synchronized generateCmd()V
    .locals 4

    monitor-enter p0

    .line 830
    :try_start_0
    sget v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->currentCmd:I

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->makeDataPacket(I)Ljava/net/DatagramPacket;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 835
    :try_start_1
    iget-object v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->sendQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/LinkedBlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 837
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 838
    sget-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u53d1\u9001\u6570\u636e\u5305\u52a0\u5165\u53d1\u9001\u961f\u5217\u5f02\u5e38 780\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 841
    :cond_0
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v1, "\u751f\u6210\u53d1\u9001\u6570\u636e\u5305\u65e0\u6548"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 842
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v1, "\u751f\u6210\u53d1\u9001\u6570\u636e\u5305\u65e0\u6548"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 844
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private getBindDevData()[B
    .locals 5

    const/16 v0, 0x11

    .line 1526
    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    .line 1527
    invoke-virtual {v0}, Lbuffer/IoBuffer;->clear()Lbuffer/IoBuffer;

    .line 1528
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->getMac()[B

    move-result-object v1

    .line 1529
    sget-object v2, Lcom/yanhua/femv2/device/udp/UDPProcessor;->BIND_DATA:[B

    invoke-virtual {v0, v2}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    move-result-object v2

    invoke-virtual {v2, v1}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 1530
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    .line 1531
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "yy:MM:dd:HH:mm:ss"

    invoke-direct {v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 1532
    invoke-virtual {v2, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ":"

    .line 1533
    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x6

    new-array v2, v2, [B

    const/4 v3, 0x0

    .line 1535
    :goto_0
    array-length v4, v1

    if-ge v3, v4, :cond_0

    .line 1536
    aget-object v4, v1, v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    int-to-byte v4, v4

    .line 1537
    aput-byte v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1539
    :cond_0
    invoke-virtual {v0, v2}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 1540
    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    return-object v0
.end method

.method private getGetCodeData()[B
    .locals 3

    .line 1550
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->argsData:[B

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 1552
    :cond_0
    sget-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->GET_CODE_DATA:[B

    array-length v1, v1

    array-length v0, v0

    add-int/2addr v1, v0

    invoke-static {v1}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    .line 1553
    sget-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->GET_CODE_DATA:[B

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->argsData:[B

    invoke-virtual {v1, v2}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 1554
    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    return-object v0
.end method

.method private getMac()[B
    .locals 4

    .line 988
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->MACADDRESS:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 989
    invoke-static {}, Lcom/yanhua/femv2/utils/ToolUtils;->getMacAddress()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->MACADDRESS:Ljava/lang/String;

    .line 990
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MAC:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->MACADDRESS:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 991
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->MACADDRESS:Ljava/lang/String;

    const-string v1, ":"

    const-string v3, ""

    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->MACADDRESS:Ljava/lang/String;

    .line 992
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->MACADDRESS:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/ToolsHexString;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->macBytes:[B

    .line 993
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->macBytes:[B

    invoke-static {v2}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 995
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->macBytes:[B

    return-object v0
.end method

.method private getRecvBuffer()[B
    .locals 4

    .line 1572
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->recvBufPool:Ljava/util/ArrayList;

    monitor-enter v0

    const/4 v1, 0x0

    .line 1574
    :try_start_0
    sget-object v2, Lcom/yanhua/femv2/device/udp/UDPProcessor;->recvBufPool:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_0

    .line 1575
    sget-object v2, Lcom/yanhua/femv2/device/udp/UDPProcessor;->recvBufPool:Ljava/util/ArrayList;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v1, v2

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :catch_0
    move-exception v2

    .line 1578
    :try_start_1
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    .line 1580
    :cond_0
    :goto_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v1, :cond_1

    const/16 v0, 0x200

    new-array v1, v0, [B

    :cond_1
    return-object v1

    :goto_1
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method private getResetData()[B
    .locals 2

    .line 1543
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->RESET_DATA:[B

    array-length v0, v0

    add-int/lit8 v0, v0, 0x6

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 1544
    sget-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->RESET_DATA:[B

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 1545
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->getMac()[B

    move-result-object v1

    .line 1546
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 1547
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    return-object v0
.end method

.method private getSCanData()[B
    .locals 4

    .line 1503
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->SCAN_DATA:[B

    array-length v0, v0

    add-int/lit8 v0, v0, 0x5

    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    const/16 v1, -0x5b

    .line 1504
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/16 v1, 0x5a

    .line 1505
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/4 v1, 0x0

    .line 1506
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 1507
    sget-object v2, Lcom/yanhua/femv2/device/udp/UDPProcessor;->SCAN_DATA:[B

    invoke-virtual {v0, v2}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 1508
    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object v2

    invoke-virtual {v0}, Lbuffer/IoBuffer;->position()I

    move-result v3

    invoke-static {v2, v1, v3}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->checksum([BII)B

    move-result v1

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 1509
    invoke-virtual {v0}, Lbuffer/IoBuffer;->flip()Lbuffer/IoBuffer;

    .line 1510
    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    return-object v0
.end method

.method private init()V
    .locals 2

    .line 492
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->initAttrs()V

    .line 493
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->initSocket()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 494
    invoke-static {}, Lcom/hoho/android/usbserial/util/ThreadCachePoolUtil;->getInstance()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/device/udp/UDPProcessor$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor$1;-><init>(Lcom/yanhua/femv2/device/udp/UDPProcessor;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 507
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_0

    .line 508
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    :cond_0
    return-void
.end method

.method private initAttrs()V
    .locals 3

    const/4 v0, 0x0

    .line 513
    iput-boolean v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isFinish:Z

    .line 514
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isBindTimerStart:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 515
    new-instance v0, Lcom/my/timer/MyTimer;

    const/16 v1, 0x1e

    invoke-direct {v0, p0, v1}, Lcom/my/timer/MyTimer;-><init>(Ljava/lang/Object;I)V

    iput-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->timer:Lcom/my/timer/MyTimer;

    .line 516
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object v0

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    .line 517
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    const-string v1, "last_bind_dev_id"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->lastBindDevId:Ljava/lang/String;

    .line 518
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mDevInfoMap:Ljava/util/concurrent/ConcurrentMap;

    return-void
.end method

.method private initRecvThread()V
    .locals 2

    .line 592
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mRecvThread:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-nez v0, :cond_1

    .line 593
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/yanhua/femv2/device/udp/UDPProcessor$3;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor$3;-><init>(Lcom/yanhua/femv2/device/udp/UDPProcessor;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mRecvThread:Ljava/lang/Thread;

    .line 644
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mRecvThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_1
    return-void
.end method

.method private initRunnable_ForACDP2_6003()V
    .locals 5

    .line 1622
    new-instance v0, Lcom/yanhua/femv2/device/udp/UDPProcessor$7;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor$7;-><init>(Lcom/yanhua/femv2/device/udp/UDPProcessor;)V

    iput-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mReceiveRunnable_6003:Ljava/lang/Runnable;

    .line 1661
    new-instance v0, Lcom/yanhua/femv2/device/udp/UDPProcessor$8;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor$8;-><init>(Lcom/yanhua/femv2/device/udp/UDPProcessor;)V

    iput-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mSendRunnable_6003:Ljava/lang/Runnable;

    .line 1700
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mSocket_6003:Ljava/net/Socket;

    new-instance v1, Ljava/net/InetSocketAddress;

    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v2

    iget-object v2, v2, Lcom/yanhua/femv2/device/DeviceManager$Device;->mHost:Ljava/lang/String;

    iget v3, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mServerPort_6003:I

    invoke-direct {v1, v2, v3}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v2, 0x1388

    invoke-virtual {v0, v1, v2}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 1701
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mSocket_6003:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1702
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mSocket_6003:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mInputStream_6003:Ljava/io/InputStream;

    .line 1703
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mSocket_6003:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mOutputStream_6003:Ljava/io/OutputStream;

    .line 1704
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    iget-object v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mReceiveRunnable_6003:Ljava/lang/Runnable;

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1705
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    iget-object v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mSendRunnable_6003:Ljava/lang/Runnable;

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 1708
    iput-boolean v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isFirstSendTimeTotcp6003:Z

    .line 1709
    sget-object v2, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5f02\u5e38 \u53d1\u9001\u6570\u636e\u5305\u52a0\u5165\u53d1\u9001\u961f\u5217\u5f02\u5e38 1561\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1710
    sget-object v2, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "eeeee \u5f02\u5e38 6003 \u53d1\u9001\u6570\u636e\u5305\u52a0\u5165\u53d1\u9001\u961f\u5217\u5f02\u5e38 1557 err \uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1711
    iput-boolean v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isinittcp6003:Z

    .line 1712
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isTcp6003Timeout()V

    .line 1713
    iget-boolean v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isinittcp6003:Z

    if-nez v0, :cond_0

    .line 1714
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->selectBindOrScanDevice()V

    :cond_0
    :goto_0
    return-void
.end method

.method private initSendThread()V
    .locals 2

    .line 534
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mSendThread:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-nez v0, :cond_1

    .line 535
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/yanhua/femv2/device/udp/UDPProcessor$2;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor$2;-><init>(Lcom/yanhua/femv2/device/udp/UDPProcessor;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mSendThread:Ljava/lang/Thread;

    .line 587
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mSendThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_1
    return-void
.end method

.method private initSocket()Z
    .locals 4

    const/4 v0, 0x0

    .line 521
    iput-boolean v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isSocketValidate:Z

    .line 523
    :try_start_0
    new-instance v0, Ljava/net/DatagramSocket;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/net/DatagramSocket;-><init>(Ljava/net/SocketAddress;)V

    iput-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mSocket:Ljava/net/DatagramSocket;

    .line 524
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mSocket:Ljava/net/DatagramSocket;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/net/DatagramSocket;->setReuseAddress(Z)V

    .line 525
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mSocket:Ljava/net/DatagramSocket;

    new-instance v2, Ljava/net/InetSocketAddress;

    const/16 v3, 0x1771

    invoke-direct {v2, v3}, Ljava/net/InetSocketAddress;-><init>(I)V

    invoke-virtual {v0, v2}, Ljava/net/DatagramSocket;->bind(Ljava/net/SocketAddress;)V

    .line 526
    iput-boolean v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isSocketValidate:Z
    :try_end_0
    .catch Ljava/net/SocketException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 528
    invoke-virtual {v0}, Ljava/net/SocketException;->printStackTrace()V

    .line 529
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v1, "\u521d\u59cb\u5316UDP-SOCKET\u5931\u8d25"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 531
    :goto_0
    iget-boolean v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isSocketValidate:Z

    return v0
.end method

.method private isTcp6003Timeout()V
    .locals 4

    .line 1138
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->closeTcp6003()V

    .line 1140
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isBindTimerStart:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1141
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->timer:Lcom/my/timer/MyTimer;

    const-wide/32 v2, 0x75bcd15

    invoke-virtual {v0, v2, v3}, Lcom/my/timer/MyTimer;->cancel(J)V

    const-string v0, "udp_dev_unbind_event"

    const/4 v2, 0x0

    .line 1142
    invoke-direct {p0, v0, v2}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->sendAndroidBroadcast(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 1143
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v2, "\u7ed1\u5b9a\u5df2\u7ecf\u8d85\u65f6\uff08\u8bbe\u5907\u5931\u8054\uff09"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1144
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1145
    sput v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->currentCmd:I

    return-void
.end method

.method private makeDataPacket(I)Ljava/net/DatagramPacket;
    .locals 2

    .line 1454
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/net/HostPot;->isWifiApOpen(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->SCAN_ADDR_HOSTPOT:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v0, "255.255.255.255"

    :goto_0
    if-nez p1, :cond_1

    goto :goto_1

    .line 1455
    :cond_1
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->deviceAddr:Ljava/lang/String;

    :goto_1
    const/16 v1, 0x1771

    invoke-direct {p0, p1, v0, v1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->makeDataPacket(ILjava/lang/String;I)Ljava/net/DatagramPacket;

    move-result-object p1

    return-object p1
.end method

.method private makeDataPacket(ILjava/lang/String;I)Ljava/net/DatagramPacket;
    .locals 7

    const/4 v0, 0x0

    if-eqz p1, :cond_6

    const/4 v1, 0x1

    if-eq p1, v1, :cond_5

    const/4 v1, 0x2

    if-eq p1, v1, :cond_3

    const/4 v1, 0x3

    if-eq p1, v1, :cond_2

    const/4 v1, 0x4

    if-eq p1, v1, :cond_1

    const/4 v1, 0x5

    if-eq p1, v1, :cond_0

    move-object p1, v0

    goto :goto_0

    .line 1485
    :cond_0
    sget-object p1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->CHECKVERSION_DATA:[B

    goto :goto_0

    .line 1478
    :cond_1
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->getGetCodeData()[B

    move-result-object p1

    goto :goto_0

    .line 1481
    :cond_2
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->getResetData()[B

    move-result-object p1

    goto :goto_0

    .line 1472
    :cond_3
    sget-boolean p1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isshowlog:Z

    if-eqz p1, :cond_4

    .line 1473
    sget-object p1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v1, "makeDataPacket(int cmd, String host, int port)---->SEND_CMD_UNBIND"

    invoke-static {p1, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1475
    :cond_4
    sget-object p1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->UNBIND_DATA:[B

    goto :goto_0

    .line 1469
    :cond_5
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->getBindDevData()[B

    move-result-object p1

    goto :goto_0

    .line 1466
    :cond_6
    sget-object p1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->SCAN_DATA:[B

    :goto_0
    if-eqz p1, :cond_7

    .line 1491
    :try_start_0
    invoke-static {p1}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->pack([B)[B

    move-result-object v2

    .line 1492
    new-instance p1, Ljava/net/DatagramPacket;

    const/4 v3, 0x0

    array-length v4, v2

    invoke-static {p2}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v5

    move-object v1, p1

    move v6, p3

    invoke-direct/range {v1 .. v6}, Ljava/net/DatagramPacket;-><init>([BIILjava/net/InetAddress;I)V
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 1494
    invoke-virtual {p1}, Ljava/net/UnknownHostException;->printStackTrace()V

    .line 1495
    sget-object p2, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u751f\u6210\u53d1\u9001\u5305\u5f02\u5e38\uff1a"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/net/UnknownHostException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 1498
    :cond_7
    sget-object p1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string p2, "\u53d1\u9001\u6570\u636e\u4e0d\u80fd\u4e3a\u7a7a"

    invoke-static {p1, p2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-object v0
.end method

.method private makeDataPacketforCheckversion(I)Ljava/net/DatagramPacket;
    .locals 2

    .line 1459
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/net/HostPot;->isWifiApOpen(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->SCAN_ADDR_HOSTPOT:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v0, "255.255.255.255"

    :goto_0
    if-nez p1, :cond_1

    goto :goto_1

    .line 1460
    :cond_1
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->deviceAddr:Ljava/lang/String;

    :goto_1
    const/16 v1, 0x1771

    invoke-direct {p0, p1, v0, v1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->makeDataPacket(ILjava/lang/String;I)Ljava/net/DatagramPacket;

    move-result-object p1

    return-object p1
.end method

.method private parseBindData([BI)V
    .locals 6

    .line 1056
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->timer:Lcom/my/timer/MyTimer;

    const-wide/32 v1, 0x75bcd15

    invoke-virtual {v0, v1, v2}, Lcom/my/timer/MyTimer;->reStart(J)J

    const/16 v0, 0xf

    if-le p2, v0, :cond_1

    const/16 p2, 0x9

    const/4 v1, 0x6

    .line 1059
    invoke-static {p1, p2, v1}, Lcom/yanhua/femv2/utils/StringConverter;->toHexString([BII)Ljava/lang/String;

    move-result-object p2

    .line 1062
    iget-object v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isInBuiness:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->MACADDRESS:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1065
    invoke-static {}, Lcom/yanhua/femv2/utils/AppBuildUtils;->isHardWareDbg()Z

    move-result p2

    if-nez p2, :cond_1

    .line 1066
    sget-object p1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string p2, "\u4e1a\u52a1\u8fdb\u884c\u4e2d\uff0cUDP_DEV_UNNORMAL_RESET_EVENT \u4f46MAC\u5730\u5740\u975e\u539f\u6837\u8fd4\u56de\uff08BOOT\u5c42\uff09"

    invoke-static {p1, p2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1067
    sget-object p1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string p2, "\u4e1a\u52a1\u8fdb\u884c\u4e2d\uff0c\u4f46MAC\u5730\u5740\u975e\u539f\u6837\u8fd4\u56de\uff08BOOT\u5c42\uff09"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    const-string p2, "udp_dev_unnormal_reset_event"

    .line 1068
    invoke-direct {p0, p2, p1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->sendAndroidBroadcast(Ljava/lang/String;Landroid/os/Bundle;)V

    return-void

    .line 1072
    :cond_0
    iget-object v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isInBuiness:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->MACADDRESS:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 1074
    invoke-static {}, Lcom/yanhua/femv2/utils/AppBuildUtils;->isHardWareDbg()Z

    move-result p2

    if-nez p2, :cond_1

    .line 1075
    sget-object p1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string p2, "app\u5728boot\u5c42\u4f46\u8bbe\u5907\u5728\u5e94\u7528\u5c42\uff0c\u5219\u9700\u8981\u590d\u4f4d\u8bbe\u5907(\u91cd\u7f6e\u8bbe\u5907\u72b6\u6001)"

    invoke-static {p1, p2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1076
    sget-object p1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1077
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->resetDevState()V

    return-void

    .line 1082
    :cond_1
    iget-object p2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->lastBindDevId:Ljava/lang/String;

    invoke-static {p2}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_2

    return-void

    .line 1085
    :cond_2
    iget-object p2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mDevInfoMap:Ljava/util/concurrent/ConcurrentMap;

    iget-object v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->lastBindDevId:Ljava/lang/String;

    invoke-interface {p2, v1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/yanhua/femv2/device/mode/DeviceInfo;

    if-nez p2, :cond_3

    .line 1087
    sget-object p1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string p2, "\u83b7\u53d6\u7ed1\u5b9a\u8bbe\u5907\u4fe1\u606f\u5931\u8d25"

    invoke-static {p1, p2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1088
    sget-object p1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1089
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object p1

    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/yanhua/femv2/device/DeviceManager$Device;->mConnected:Z

    return-void

    .line 1094
    :cond_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p2, v1, v2}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->setTime(J)V

    .line 1096
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v1

    invoke-virtual {p2}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getIp()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/yanhua/femv2/device/DeviceManager$Device;->mHost:Ljava/lang/String;

    .line 1097
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v1

    invoke-virtual {p2}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getName()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/yanhua/femv2/device/DeviceManager$Device;->devName:Ljava/lang/String;

    .line 1098
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object v1

    invoke-virtual {v1, p2}, Lcom/yanhua/femv2/device/DeviceManager;->setDeviceInfo(Lcom/yanhua/femv2/device/mode/DeviceInfo;)V

    .line 1099
    array-length v1, p1

    const/16 v2, 0x11

    const/4 v3, 0x1

    if-le v1, v2, :cond_5

    .line 1100
    invoke-virtual {p2}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceVersionType()I

    move-result v1

    if-ne v1, v3, :cond_5

    .line 1101
    aget-byte v0, p1, v0

    const/16 v1, 0x10

    aget-byte v1, p1, v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/Utility;->byte2Short(BB)S

    move-result v0

    if-gtz v0, :cond_4

    .line 1103
    invoke-virtual {p2}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceVersionType()I

    move-result v1

    if-ne v1, v3, :cond_4

    return-void

    :cond_4
    int-to-float v0, v0

    const/high16 v1, 0x447a0000    # 1000.0f

    div-float/2addr v0, v1

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-lez v1, :cond_5

    .line 1109
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->df:Ljava/text/DecimalFormat;

    float-to-double v4, v0

    invoke-virtual {v2, v4, v5}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/yanhua/femv2/device/DeviceManager$Device;->mVoltage:Ljava/lang/String;

    .line 1114
    :cond_5
    array-length v0, p1

    .line 1117
    array-length v0, p1

    const/16 v1, 0x20

    if-le v0, v1, :cond_6

    .line 1119
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    const/16 v1, 0x1f

    aget-byte p1, p1, v1

    iput-byte p1, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mSignal:B

    .line 1121
    :cond_6
    sget-object p1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u7ed1\u5b9a\u6210\u529f DevName:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v1

    iget-object v1, v1, Lcom/yanhua/femv2/device/DeviceManager$Device;->devName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", Voltage:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1122
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v1

    iget-object v1, v1, Lcom/yanhua/femv2/device/DeviceManager$Device;->mVoltage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", Signal:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v1

    iget-byte v1, v1, Lcom/yanhua/femv2/device/DeviceManager$Device;->mSignal:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1121
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1124
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object p1

    iput-boolean v3, p1, Lcom/yanhua/femv2/device/DeviceManager$Device;->mConnected:Z

    .line 1125
    iget p1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->bindDevCount:I

    const/4 v0, 0x5

    if-ge p1, v0, :cond_7

    add-int/2addr p1, v3

    .line 1126
    iput p1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->bindDevCount:I

    .line 1127
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string v0, "udp_dev_bind_state_key"

    .line 1128
    invoke-virtual {p1, v0, v3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1129
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->devName:Ljava/lang/String;

    const-string v1, "udp_dev_bind_name_key"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1130
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    iget-byte v0, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mSignal:B

    const-string v1, "udp_dev_bind_signal_key"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putByte(Ljava/lang/String;B)V

    const-string v0, "udp_dev_bind_event"

    .line 1131
    invoke-direct {p0, v0, p1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->sendAndroidBroadcast(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 1132
    invoke-direct {p0, p2}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->checkLoadLicenseFile(Lcom/yanhua/femv2/device/mode/DeviceInfo;)V

    :cond_7
    return-void
.end method

.method private parseScanData([BI)V
    .locals 12

    if-nez p1, :cond_0

    return-void

    .line 1159
    :cond_0
    new-instance v0, Lcom/yanhua/femv2/device/mode/DeviceInfo;

    invoke-direct {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;-><init>()V

    .line 1164
    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const/4 v2, 0x4

    new-array v3, v2, [Ljava/lang/Object;

    const/16 v4, 0x9

    aget-byte v5, p1, v4

    and-int/lit16 v5, v5, 0xff

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v3, v6

    const/16 v5, 0xa

    aget-byte v7, p1, v5

    and-int/lit16 v7, v7, 0xff

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v8, 0x1

    aput-object v7, v3, v8

    const/16 v7, 0xb

    aget-byte v7, p1, v7

    and-int/lit16 v7, v7, 0xff

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v9, 0x2

    aput-object v7, v3, v9

    const/16 v7, 0xc

    aget-byte v7, p1, v7

    and-int/lit16 v7, v7, 0xff

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v10, 0x3

    aput-object v7, v3, v10

    const-string v7, "%d.%d.%d.%d"

    invoke-static {v1, v7, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->setIp(Ljava/lang/String;)V

    const/16 v1, 0x1f

    if-le p2, v1, :cond_1

    const/16 v3, 0xf

    const/16 v7, 0x10

    .line 1166
    invoke-static {p1, v3, v7}, Lcom/yanhua/femv2/utils/StringConverter;->toHexString([BII)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->setDeviceID(Ljava/lang/String;)V

    :cond_1
    const/16 v3, 0x21

    if-le p2, v3, :cond_2

    .line 1168
    invoke-static {p1, v1, v9}, Lcom/yanhua/femv2/utils/StringConverter;->toHexString([BII)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->setSTM8(Ljava/lang/String;)V

    :cond_2
    const/16 v1, 0x22

    if-le p2, v1, :cond_3

    .line 1170
    invoke-static {p1, v3, v8}, Lcom/yanhua/femv2/utils/StringConverter;->toHexString([BII)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->set3GMODE(Ljava/lang/String;)V

    :cond_3
    const/16 v1, 0x26

    if-le p2, v1, :cond_4

    const/16 v3, 0x24

    .line 1172
    invoke-static {p1, v3, v9}, Lcom/yanhua/femv2/utils/StringConverter;->toHexString([BII)Ljava/lang/String;

    :cond_4
    const/16 v3, 0x46

    if-le p2, v3, :cond_5

    const/16 v7, 0x20

    .line 1175
    invoke-static {p1, v1, v7}, Lcom/yanhua/femv2/utils/StringConverter;->toHexString([BII)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->setName(Ljava/lang/String;)V

    .line 1176
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/yanhua/femv2/utils/HexUtils;->convertHexToString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->setName(Ljava/lang/String;)V

    :cond_5
    const/16 v1, 0x47

    if-le p2, v1, :cond_6

    .line 1189
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v7

    aget-byte v3, p1, v3

    iput-byte v3, v7, Lcom/yanhua/femv2/device/DeviceManager$Device;->mSignal:B

    :cond_6
    const/16 v3, 0x48

    if-le p2, v3, :cond_8

    .line 1193
    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    const/16 v3, 0xb1

    if-ne v1, v3, :cond_7

    .line 1194
    invoke-virtual {v0, v9}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->setDeviceVersionType(I)V

    goto :goto_0

    .line 1196
    :cond_7
    invoke-virtual {v0, v8}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->setDeviceVersionType(I)V

    :cond_8
    :goto_0
    const/16 v1, 0xd

    new-array v1, v1, [B

    .line 1202
    array-length v3, v1

    add-int/2addr v3, v8

    if-le p2, v3, :cond_b

    .line 1203
    array-length v3, v1

    sub-int/2addr p2, v3

    sub-int/2addr p2, v8

    array-length v3, v1

    invoke-static {p1, p2, v1, v6, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/16 p2, -0x50

    .line 1204
    aget-byte v3, v1, v6

    if-ne p2, v3, :cond_a

    .line 1205
    invoke-static {v1, v8, v5}, Lcom/yanhua/femv2/utils/StringConverter;->bytesToString([BII)Ljava/lang/String;

    move-result-object p2

    .line 1206
    sget-object v3, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    new-array v7, v10, [Ljava/lang/Object;

    .line 1207
    invoke-virtual {p2, v6, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v7, v6

    const/4 v11, 0x7

    .line 1208
    invoke-virtual {p2, v2, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v7, v8

    .line 1209
    invoke-virtual {p2, v11, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    aput-object p2, v7, v9

    const-string p2, "%s %s %s"

    .line 1206
    invoke-static {v3, p2, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 1210
    invoke-static {v1, v5, v10}, Lcom/yanhua/femv2/utils/StringConverter;->toHexString([BII)Ljava/lang/String;

    move-result-object v1

    .line 1212
    sget-object v2, Lcom/yanhua/femv2/common/AppContext;->mainActivity:Landroid/app/Activity;

    if-eqz v2, :cond_9

    sget-object v2, Lcom/yanhua/femv2/common/AppContext;->mainActivity:Landroid/app/Activity;

    goto :goto_1

    :cond_9
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v2

    .line 1213
    :goto_1
    sget-object v3, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    const v4, 0x7f100075

    .line 1214
    invoke-virtual {v2, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-array v4, v9, [Ljava/lang/Object;

    aput-object p2, v4, v6

    aput-object v1, v4, v8

    .line 1213
    invoke-static {v3, v2, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 1216
    invoke-virtual {v0, p2}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->setVersionInfo(Ljava/lang/String;)V

    :cond_a
    new-array p2, v8, [B

    .line 1220
    array-length v1, p1

    add-int/lit8 v1, v1, -0x6

    aget-byte p1, p1, v1

    aput-byte p1, p2, v6

    .line 1221
    invoke-static {p2}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([B)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->convertHexToString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1222
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->setACDPVersion(Ljava/lang/String;)V

    .line 1225
    :cond_b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    invoke-virtual {v0, p1, p2}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->setTime(J)V

    .line 1226
    iget-object p1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mDevInfoMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceID()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2, v0}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1228
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->sendDiscoverBroadcast()V

    .line 1229
    iget-object p1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->lastBindDevId:Ljava/lang/String;

    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_10

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceID()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->lastBindDevId:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_10

    .line 1230
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceVersionType()I

    move-result p1

    if-ne p1, v9, :cond_f

    .line 1231
    sget-boolean p1, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->connected:Z

    if-nez p1, :cond_e

    .line 1235
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getIp()Ljava/lang/String;

    move-result-object p1

    const-string p2, "0.0.0.0"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d

    .line 1237
    iget-object p1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->needBindDeviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

    if-eqz p1, :cond_c

    .line 1239
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->needBindDeviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

    invoke-virtual {p2}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getIp()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/yanhua/femv2/device/DeviceManager$Device;->mHost:Ljava/lang/String;

    .line 1240
    iget-object p1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->needBindDeviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getIp()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_c
    const-string p1, ""

    goto :goto_2

    .line 1244
    :cond_d
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object p1

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getIp()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/yanhua/femv2/device/DeviceManager$Device;->mHost:Ljava/lang/String;

    .line 1245
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getIp()Ljava/lang/String;

    move-result-object p1

    .line 1249
    :goto_2
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object p2

    iget-object p2, p2, Lcom/yanhua/femv2/device/DeviceManager$Device;->mHost:Ljava/lang/String;

    if-eqz p2, :cond_e

    .line 1250
    iget-boolean p2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isinittcp6003:Z

    if-nez p2, :cond_e

    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object p2

    iget-object p2, p2, Lcom/yanhua/femv2/device/DeviceManager$Device;->mHost:Ljava/lang/String;

    const-string v1, "192"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_e

    .line 1251
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object p2

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p2, Lcom/yanhua/femv2/device/DeviceManager$Device;->devName:Ljava/lang/String;

    .line 1252
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object p2

    invoke-virtual {p2, v0}, Lcom/yanhua/femv2/device/DeviceManager;->setDeviceInfo(Lcom/yanhua/femv2/device/mode/DeviceInfo;)V

    .line 1254
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->stop()V

    .line 1255
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->closeTcp6003()V

    .line 1256
    iput-boolean v8, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isinittcp6003:Z

    .line 1257
    new-instance p2, Ljava/net/Socket;

    invoke-direct {p2}, Ljava/net/Socket;-><init>()V

    iput-object p2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mSocket_6003:Ljava/net/Socket;

    .line 1259
    :try_start_0
    iget-object p2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mSocket_6003:Ljava/net/Socket;

    invoke-virtual {p2, v8}, Ljava/net/Socket;->setKeepAlive(Z)V

    .line 1260
    iget-object p2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mSocket_6003:Ljava/net/Socket;

    invoke-virtual {p2, v8}, Ljava/net/Socket;->setTcpNoDelay(Z)V

    .line 1261
    iget-object p2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mSocket_6003:Ljava/net/Socket;

    const/16 v1, 0x1388

    invoke-virtual {p2, v1}, Ljava/net/Socket;->setSoTimeout(I)V
    :try_end_0
    .catch Ljava/net/SocketException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception p2

    .line 1263
    invoke-virtual {p2}, Ljava/net/SocketException;->printStackTrace()V

    .line 1264
    sget-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u521b\u5efa6003\u5f02\u5e38\uff1ae"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/net/SocketException;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1266
    :goto_3
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->initRunnable_ForACDP2_6003()V

    .line 1267
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object p2

    const/16 v1, 0x15

    invoke-virtual {p2, v1, p1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->startConnect(ILjava/lang/String;)V

    .line 1268
    sget-object p1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string p2, "6003 \u521b\u5efa \uff0cip\u4e0d\u4e3a\u7a7a\u5224\u65ad"

    invoke-static {p1, p2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1274
    :cond_e
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->checkLoadLicenseFile(Lcom/yanhua/femv2/device/mode/DeviceInfo;)V

    goto :goto_4

    .line 1278
    :cond_f
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object p1

    invoke-virtual {p1, v8}, Lcom/yanhua/femv2/acdp2tcp/Controller;->setCurrentConnectionMode(I)V

    .line 1279
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getIp()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->deviceAddr:Ljava/lang/String;

    .line 1280
    iget-object p1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isBindTimerStart:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1281
    sput v8, Lcom/yanhua/femv2/device/udp/UDPProcessor;->currentCmd:I

    goto :goto_4

    .line 1284
    :cond_10
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object p1

    const/4 p2, 0x0

    iput-object p2, p1, Lcom/yanhua/femv2/device/DeviceManager$Device;->mHost:Ljava/lang/String;

    .line 1285
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object p1

    iput-object p2, p1, Lcom/yanhua/femv2/device/DeviceManager$Device;->devName:Ljava/lang/String;

    .line 1286
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/device/DeviceManager;->setDeviceInfo(Lcom/yanhua/femv2/device/mode/DeviceInfo;)V

    :goto_4
    return-void
.end method

.method private parseScanDataacdp2([BI)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    const/4 v3, 0x7

    .line 1297
    aget-byte v4, v1, v3

    and-int/lit16 v4, v4, 0xff

    const/16 v5, 0x8

    .line 1298
    aget-byte v5, v1, v5

    and-int/lit16 v5, v5, 0xff

    const/4 v6, 0x1

    const/16 v7, 0x44

    if-eq v4, v7, :cond_0

    if-eq v5, v6, :cond_0

    return-void

    :cond_0
    if-nez v1, :cond_1

    return-void

    :cond_1
    const/16 v4, 0x47

    .line 1307
    aget-byte v5, v1, v4

    and-int/lit16 v5, v5, 0xff

    const/16 v7, 0xb0

    if-ne v5, v7, :cond_2

    return-void

    .line 1312
    :cond_2
    iput-boolean v6, v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->keepLiveFrame:Z

    .line 1314
    new-instance v5, Lcom/yanhua/femv2/device/mode/DeviceInfo;

    invoke-direct {v5}, Lcom/yanhua/femv2/device/mode/DeviceInfo;-><init>()V

    .line 1319
    sget-object v7, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const/4 v8, 0x4

    new-array v9, v8, [Ljava/lang/Object;

    const/16 v10, 0x9

    aget-byte v11, v1, v10

    and-int/lit16 v11, v11, 0xff

    .line 1320
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/4 v12, 0x0

    aput-object v11, v9, v12

    const/16 v11, 0xa

    aget-byte v13, v1, v11

    and-int/lit16 v13, v13, 0xff

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v9, v6

    const/16 v13, 0xb

    aget-byte v13, v1, v13

    and-int/lit16 v13, v13, 0xff

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const/4 v14, 0x2

    aput-object v13, v9, v14

    const/16 v13, 0xc

    aget-byte v13, v1, v13

    and-int/lit16 v13, v13, 0xff

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const/4 v15, 0x3

    aput-object v13, v9, v15

    const-string v13, "%d.%d.%d.%d"

    .line 1319
    invoke-static {v7, v13, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->setIp(Ljava/lang/String;)V

    const/16 v7, 0x1f

    if-le v2, v7, :cond_3

    const/16 v9, 0xf

    const/16 v13, 0x10

    .line 1322
    invoke-static {v1, v9, v13}, Lcom/yanhua/femv2/utils/StringConverter;->toHexString([BII)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->setDeviceID(Ljava/lang/String;)V

    :cond_3
    const/16 v9, 0x21

    if-le v2, v9, :cond_4

    .line 1326
    invoke-static {v1, v7, v14}, Lcom/yanhua/femv2/utils/StringConverter;->toHexString([BII)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v5, v13}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->setSTM8(Ljava/lang/String;)V

    :cond_4
    const/16 v13, 0x22

    if-le v2, v13, :cond_5

    .line 1329
    invoke-static {v1, v9, v6}, Lcom/yanhua/femv2/utils/StringConverter;->toHexString([BII)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->set3GMODE(Ljava/lang/String;)V

    :cond_5
    const/16 v9, 0x26

    if-le v2, v9, :cond_6

    const/16 v13, 0x24

    .line 1333
    aget-byte v13, v1, v13

    and-int/lit16 v13, v13, 0xff

    const/16 v16, 0x25

    .line 1334
    aget-byte v10, v1, v16

    and-int/lit16 v10, v10, 0xff

    if-lez v13, :cond_6

    .line 1336
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v3

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, "."

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v3, Lcom/yanhua/femv2/device/DeviceManager$Device;->mVoltage:Ljava/lang/String;

    .line 1337
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v3

    invoke-virtual {v3}, Lcom/yanhua/femv2/acdp2tcp/Controller;->setVoltage2JS()V

    :cond_6
    const/16 v3, 0x20

    const/16 v8, 0x46

    if-le v2, v8, :cond_7

    .line 1341
    invoke-static {v1, v9, v3}, Lcom/yanhua/femv2/utils/StringConverter;->toHexString([BII)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->setName(Ljava/lang/String;)V

    .line 1342
    invoke-virtual {v5}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/yanhua/femv2/utils/HexUtils;->convertHexToString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->setName(Ljava/lang/String;)V

    :cond_7
    if-le v2, v4, :cond_8

    .line 1346
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v9

    aget-byte v8, v1, v8

    iput-byte v8, v9, Lcom/yanhua/femv2/device/DeviceManager$Device;->mSignal:B

    :cond_8
    const/16 v8, 0x48

    if-le v2, v8, :cond_9

    .line 1350
    aget-byte v4, v1, v4

    and-int/lit16 v4, v4, 0xff

    const/16 v8, 0xb1

    if-ne v4, v8, :cond_9

    .line 1351
    invoke-virtual {v5, v14}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->setDeviceVersionType(I)V

    :cond_9
    if-le v2, v3, :cond_a

    .line 1356
    aget-byte v3, v1, v7

    invoke-static {v3}, Lcom/yanhua/femv2/net/message/YHConverter;->byte2int(B)I

    move-result v3

    .line 1358
    sput v3, Lcom/yanhua/femv2/acdp2tcp/ConstDefine;->LOAD_DEV_STATUE:I

    :cond_a
    const/16 v3, 0xd

    new-array v3, v3, [B

    .line 1363
    array-length v4, v3

    add-int/2addr v4, v6

    if-le v2, v4, :cond_d

    .line 1364
    array-length v4, v3

    sub-int/2addr v2, v4

    sub-int/2addr v2, v6

    array-length v4, v3

    invoke-static {v1, v2, v3, v12, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/16 v2, -0x50

    .line 1365
    aget-byte v4, v3, v12

    if-ne v2, v4, :cond_c

    .line 1366
    invoke-static {v3, v6, v11}, Lcom/yanhua/femv2/utils/StringConverter;->bytesToString([BII)Ljava/lang/String;

    move-result-object v2

    .line 1367
    sget-object v4, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    new-array v7, v15, [Ljava/lang/Object;

    const/4 v8, 0x4

    .line 1368
    invoke-virtual {v2, v12, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v7, v12

    const/4 v9, 0x7

    .line 1369
    invoke-virtual {v2, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v7, v6

    const/16 v8, 0x9

    .line 1370
    invoke-virtual {v2, v9, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v7, v14

    const-string v2, "%s %s %s"

    .line 1367
    invoke-static {v4, v2, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 1371
    invoke-static {v3, v11, v15}, Lcom/yanhua/femv2/utils/StringConverter;->toHexString([BII)Ljava/lang/String;

    move-result-object v3

    .line 1373
    sget-object v4, Lcom/yanhua/femv2/common/AppContext;->mainActivity:Landroid/app/Activity;

    if-eqz v4, :cond_b

    sget-object v4, Lcom/yanhua/femv2/common/AppContext;->mainActivity:Landroid/app/Activity;

    goto :goto_0

    :cond_b
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v4

    .line 1374
    :goto_0
    sget-object v7, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    const v8, 0x7f100075

    .line 1375
    invoke-virtual {v4, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-array v8, v14, [Ljava/lang/Object;

    aput-object v2, v8, v12

    aput-object v3, v8, v6

    .line 1374
    invoke-static {v7, v4, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 1377
    invoke-virtual {v5, v2}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->setVersionInfo(Ljava/lang/String;)V

    :cond_c
    new-array v2, v6, [B

    .line 1381
    array-length v3, v1

    add-int/lit8 v3, v3, -0x6

    aget-byte v1, v1, v3

    aput-byte v1, v2, v12

    .line 1383
    invoke-static {v2}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([B)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->convertHexToString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1384
    invoke-virtual {v5, v1}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->setACDPVersion(Ljava/lang/String;)V

    .line 1386
    :cond_d
    sget-boolean v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mACDP2SerialBind:Z

    if-eqz v1, :cond_e

    .line 1388
    invoke-direct {v0, v5}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->checkLoadLicenseFile(Lcom/yanhua/femv2/device/mode/DeviceInfo;)V

    .line 1389
    sput-boolean v12, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mACDP2SerialBind:Z

    .line 1392
    :cond_e
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v1

    iput-boolean v6, v1, Lcom/yanhua/femv2/device/DeviceManager$Device;->mConnected:Z

    .line 1393
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v5, v1, v2}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->setTime(J)V

    .line 1395
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v1

    invoke-virtual {v5}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getIp()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/yanhua/femv2/device/DeviceManager$Device;->mHost:Ljava/lang/String;

    .line 1396
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v1

    invoke-virtual {v5}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getName()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/yanhua/femv2/device/DeviceManager$Device;->devName:Ljava/lang/String;

    .line 1397
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object v1

    invoke-virtual {v1, v5}, Lcom/yanhua/femv2/device/DeviceManager;->setDeviceInfo(Lcom/yanhua/femv2/device/mode/DeviceInfo;)V

    .line 1399
    invoke-virtual {v5}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceID()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->lastBindDevId:Ljava/lang/String;

    .line 1400
    sget-boolean v1, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->connected:Z

    if-eqz v1, :cond_10

    .line 1401
    invoke-virtual {v5}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/yanhua/femv2/support/LanguageChange;->isNeedChangeLang(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 1402
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v1

    invoke-virtual {v1, v5}, Lcom/yanhua/femv2/acdp2tcp/Controller;->changeCHVersion(Lcom/yanhua/femv2/device/mode/DeviceInfo;)V

    return-void

    .line 1405
    :cond_f
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v1

    const/16 v2, 0x16

    invoke-virtual {v5}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getIp()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/yanhua/femv2/acdp2tcp/Controller;->startConnect(ILjava/lang/String;)V

    .line 1406
    invoke-virtual/range {p0 .. p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->stop()V

    goto :goto_1

    .line 1409
    :cond_10
    iput-object v5, v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->needBindDeviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

    .line 1412
    :goto_1
    iget v1, v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->bindDevCount:I

    const/4 v2, 0x5

    if-ge v1, v2, :cond_11

    add-int/2addr v1, v6

    .line 1413
    iput v1, v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->bindDevCount:I

    .line 1414
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "udp_dev_bind_state_key"

    .line 1415
    invoke-virtual {v1, v2, v6}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1416
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v2

    iget-object v2, v2, Lcom/yanhua/femv2/device/DeviceManager$Device;->devName:Ljava/lang/String;

    const-string v3, "udp_dev_bind_name_key"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1417
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v2

    iget-byte v2, v2, Lcom/yanhua/femv2/device/DeviceManager$Device;->mSignal:B

    const-string v3, "udp_dev_bind_signal_key"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putByte(Ljava/lang/String;B)V

    const-string v2, "udp_dev_bind_event"

    .line 1418
    invoke-direct {v0, v2, v1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->sendAndroidBroadcast(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_11
    return-void
.end method

.method private processData([B)V
    .locals 5

    .line 1429
    array-length v0, p1

    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    return-void

    .line 1432
    :cond_0
    aget-byte v0, p1, v1

    const/16 v1, -0x2f

    if-ne v0, v1, :cond_4

    const/4 v0, 0x7

    .line 1434
    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    const/16 v1, 0x8

    .line 1435
    aget-byte v2, p1, v1

    and-int/lit16 v2, v2, 0xff

    const/16 v3, 0x44

    const/4 v4, 0x1

    if-ne v0, v3, :cond_1

    if-ne v2, v4, :cond_1

    .line 1437
    array-length v0, p1

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->parseScanData([BI)V

    goto :goto_0

    :cond_1
    const/16 v3, 0x42

    if-ne v0, v3, :cond_2

    if-ne v2, v4, :cond_2

    .line 1439
    array-length v0, p1

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->parseBindData([BI)V

    goto :goto_0

    :cond_2
    const/16 v2, 0x45

    if-ne v0, v2, :cond_4

    .line 1441
    iget-boolean v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isGetCode:Z

    if-eqz v0, :cond_3

    return-void

    :cond_3
    const/16 v0, 0x100

    new-array v0, v0, [B

    const/4 v2, 0x0

    .line 1444
    array-length v3, v0

    invoke-static {p1, v1, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1445
    iput-boolean v4, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isGetCode:Z

    .line 1446
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string v1, "udp_dev_get_code_key"

    .line 1447
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    const-string v0, "udp_dev_get_code_event"

    .line 1448
    invoke-direct {p0, v0, p1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->sendAndroidBroadcast(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_4
    :goto_0
    return-void
.end method

.method private reuseRecvBuffer([B)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    .line 1559
    :cond_0
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->recvBufPool:Ljava/util/ArrayList;

    monitor-enter v0

    .line 1561
    :try_start_0
    sget-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->recvBufPool:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v2, 0x14

    if-le v1, v2, :cond_1

    .line 1562
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    .line 1564
    :cond_1
    :try_start_2
    sget-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->recvBufPool:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 1566
    :try_start_3
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 1568
    :goto_0
    monitor-exit v0

    return-void

    :goto_1
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method private sendAndroidBroadcast(Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 2

    .line 1029
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/DeviceManager;->getDeviceInfo()Lcom/yanhua/femv2/device/mode/DeviceInfo;

    move-result-object v0

    const-string v1, "udp_dev_bind_event"

    .line 1030
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1032
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceVersionType()I

    move-result v0

    sput v0, Lcom/yanhua/femv2/acdp2tcp/ConstDefine;->CURRENT_VERSION_NUMBER:I

    goto :goto_0

    :cond_0
    const-string v0, "udp_dev_unbind_event"

    .line 1033
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1034
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mConnected:Z

    .line 1039
    :cond_1
    :goto_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 1040
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    if-eqz p2, :cond_2

    .line 1043
    invoke-virtual {v0, p2}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 1044
    :cond_2
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/common/AppContext;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method private sendDiscoverBroadcast()V
    .locals 3

    .line 869
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 870
    invoke-static {}, Lcom/yanhua/femv2/device/mode/DeviceInfos;->getInstance()Lcom/yanhua/femv2/device/mode/DeviceInfos;

    move-result-object v1

    .line 871
    iget-object v2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mDevInfoMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/device/mode/DeviceInfos;->setMaps(Ljava/util/concurrent/ConcurrentMap;)V

    const-string v2, "udp_dev_discover_key"

    .line 872
    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    const-string v1, "udp_dev_discover_event"

    .line 873
    invoke-direct {p0, v1, v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->sendAndroidBroadcast(Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method private setRTCTimeData()[B
    .locals 4

    .line 1515
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->getBindDevData()[B

    move-result-object v0

    array-length v0, v0

    add-int/lit8 v0, v0, 0x5

    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    const/16 v1, -0x5b

    .line 1516
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/16 v1, 0x5a

    .line 1517
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/4 v1, 0x0

    .line 1518
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 1519
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->getBindDevData()[B

    move-result-object v2

    invoke-virtual {v0, v2}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 1520
    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object v2

    invoke-virtual {v0}, Lbuffer/IoBuffer;->position()I

    move-result v3

    invoke-static {v2, v1, v3}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->checksum([BII)B

    move-result v1

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 1521
    invoke-virtual {v0}, Lbuffer/IoBuffer;->flip()Lbuffer/IoBuffer;

    .line 1522
    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    return-object v0
.end method

.method private sleep(J)V
    .locals 0

    .line 1588
    :try_start_0
    invoke-static {p1, p2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1590
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_0
    return-void
.end method


# virtual methods
.method public DLLresult(ILjava/lang/String;)V
    .locals 4

    .line 328
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->CHINESE:Ljava/util/Locale;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 p1, 0x1

    aput-object p2, v2, p1

    const-string p1, "Return code:%d, Desc:%s"

    invoke-static {v1, p1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public bindDev(Lcom/yanhua/femv2/device/mode/DeviceInfo;)V
    .locals 6

    .line 877
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mDevInfoMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceID()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/device/mode/DeviceInfo;

    if-eqz v0, :cond_2

    .line 879
    iput-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->needBindDeviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

    .line 880
    sget-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "bindDev():\u7ed1\u5b9a\u8bbe\u5907\u7c7b\u578b"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceVersionType()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 881
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceVersionType()I

    move-result v1

    const-string v2, "last_bind_dev_id"

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-ne v1, v3, :cond_0

    .line 882
    sget-boolean v1, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->connected:Z

    if-nez v1, :cond_3

    .line 883
    iget-object v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isBindTimerStart:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 884
    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceID()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->lastBindDevId:Ljava/lang/String;

    .line 885
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object p1

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object p1

    iget-object v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->lastBindDevId:Ljava/lang/String;

    .line 886
    invoke-virtual {p1, v2, v1}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;Ljava/lang/String;)Z

    .line 887
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getIp()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->deviceAddr:Ljava/lang/String;

    .line 888
    sput v4, Lcom/yanhua/femv2/device/udp/UDPProcessor;->currentCmd:I

    .line 890
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->generateCmd()V

    goto :goto_0

    .line 893
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v1

    const/4 v5, 0x1

    invoke-virtual {v1, v5}, Lcom/yanhua/femv2/acdp2tcp/Controller;->setCurrentConnectionMode(I)V

    .line 894
    iget-object v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isBindTimerStart:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 895
    sget-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->deviceAddr:Ljava/lang/String;

    invoke-static {v1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 896
    sput v3, Lcom/yanhua/femv2/device/udp/UDPProcessor;->currentCmd:I

    .line 897
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->generateCmd()V

    .line 899
    :cond_1
    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceID()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->lastBindDevId:Ljava/lang/String;

    .line 900
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object p1

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object p1

    iget-object v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->lastBindDevId:Ljava/lang/String;

    .line 901
    invoke-virtual {p1, v2, v1}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;Ljava/lang/String;)Z

    .line 902
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getIp()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->deviceAddr:Ljava/lang/String;

    .line 903
    sput v5, Lcom/yanhua/femv2/device/udp/UDPProcessor;->currentCmd:I

    .line 904
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->generateCmd()V

    goto :goto_0

    .line 907
    :cond_2
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 908
    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceID()Ljava/lang/String;

    move-result-object p1

    const-string v1, "devIdKey"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "dev_not_found_key"

    .line 909
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->sendAndroidBroadcast(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public changeSuccess(Ljava/util/concurrent/LinkedBlockingQueue;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "Lcom/yanhua/femv2/acdp2tcp/SendDataObject;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method public checkDevStatu()V
    .locals 4

    const/4 v0, 0x0

    .line 1732
    iput-boolean v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->keepLiveFrame:Z

    .line 1733
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/DeviceManager;->getDeviceInfo()Lcom/yanhua/femv2/device/mode/DeviceInfo;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1735
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/DeviceManager;->getDeviceInfo()Lcom/yanhua/femv2/device/mode/DeviceInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceVersionType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 1737
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/16 v1, 0x16

    if-ne v0, v1, :cond_0

    .line 1738
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->getInstance(Landroid/content/Context;)Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->sendKeepLiveData()V

    goto :goto_0

    .line 1741
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/16 v1, 0x15

    if-ne v0, v1, :cond_1

    .line 1742
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mOutputStream_6003:Ljava/io/OutputStream;

    if-eqz v0, :cond_1

    .line 1744
    :try_start_0
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->getSCanData()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V

    .line 1745
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mOutputStream_6003:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1747
    sget-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "e:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method

.method public closeTcp6003()V
    .locals 4

    .line 929
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v1, "closeTcp6003():\u5173\u95ed2 6003 \u4ee3\u5fc3\u8df3"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 930
    iput v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->bindDevCount:I

    .line 932
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->isShowWifiDisconnectTip()V

    .line 933
    sput-boolean v0, Lcom/yanhua/femv2/acdp2tcp/ConstDefine;->isAreadyUpdateShowIcon:Z

    .line 934
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v1

    invoke-static {v1}, Lcom/yanhua/femv2/net/HostPot;->isWifiApOpen(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 935
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v1

    const/16 v2, 0xd

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/acdp2tcp/Controller;->setNetWorkConnectIcon(I)V

    goto :goto_0

    .line 937
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v1

    const/16 v2, 0xb

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/acdp2tcp/Controller;->setNetWorkConnectIcon(I)V

    .line 939
    :goto_0
    iput-boolean v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isinittcp6003:Z

    .line 940
    iput-boolean v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isFirstSendTimeTotcp6003:Z

    .line 941
    iget-object v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mSocket_6003:Ljava/net/Socket;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/net/Socket;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    .line 943
    :try_start_0
    iget-object v2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mSocket_6003:Ljava/net/Socket;

    invoke-virtual {v2}, Ljava/net/Socket;->close()V

    .line 944
    iget-object v2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->recvQueue_6003:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v2}, Ljava/util/concurrent/LinkedBlockingQueue;->clear()V

    .line 945
    iput-object v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mSocket_6003:Ljava/net/Socket;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v2

    goto :goto_2

    :catch_0
    move-exception v2

    .line 947
    :try_start_1
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 949
    :goto_1
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v2

    iput-boolean v0, v2, Lcom/yanhua/femv2/device/DeviceManager$Device;->mConnected:Z

    .line 950
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/device/DeviceManager;->setDeviceInfo(Lcom/yanhua/femv2/device/mode/DeviceInfo;)V

    goto :goto_3

    .line 949
    :goto_2
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v3

    iput-boolean v0, v3, Lcom/yanhua/femv2/device/DeviceManager$Device;->mConnected:Z

    .line 950
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/device/DeviceManager;->setDeviceInfo(Lcom/yanhua/femv2/device/mode/DeviceInfo;)V

    .line 951
    throw v2

    :cond_1
    :goto_3
    return-void
.end method

.method public currentMode(I)V
    .locals 3

    const/4 v0, 0x0

    const/16 v1, 0x16

    if-ne p1, v1, :cond_0

    .line 435
    iput-boolean v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isRuning:Z

    .line 436
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->closeTcp6003()V

    goto :goto_0

    :cond_0
    const/16 v1, 0x15

    if-ne p1, v1, :cond_3

    .line 438
    iget-object p1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mSendThread:Ljava/lang/Thread;

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 439
    iput-object v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mSendThread:Ljava/lang/Thread;

    .line 440
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->initSendThread()V

    .line 442
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mRecvThread:Ljava/lang/Thread;

    if-eqz p1, :cond_2

    .line 443
    iput-object v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mRecvThread:Ljava/lang/Thread;

    .line 444
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->initRecvThread()V

    .line 446
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isBindTimerStart:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 447
    iget-object p1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->timer:Lcom/my/timer/MyTimer;

    const-wide/32 v1, 0x75bcd15

    invoke-virtual {p1, v1, v2}, Lcom/my/timer/MyTimer;->cancel(J)V

    .line 448
    iput-boolean v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isFinish:Z

    const/4 p1, 0x1

    .line 449
    iput-boolean p1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isRuning:Z

    .line 450
    sput v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->currentCmd:I

    .line 451
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->generateCmd()V

    :cond_3
    :goto_0
    return-void
.end method

.method public finish()V
    .locals 2

    .line 803
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->stop()V

    const/4 v0, 0x1

    .line 804
    iput-boolean v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isFinish:Z

    .line 806
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mNetStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 807
    :try_start_0
    sget-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mNetStateLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 808
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 809
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->close()V

    .line 810
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->closeTcp6003()V

    return-void

    :catchall_0
    move-exception v1

    .line 808
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public getBindHost()Ljava/lang/String;
    .locals 1

    .line 813
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->deviceAddr:Ljava/lang/String;

    return-object v0
.end method

.method public getBusinessTag()Z
    .locals 1

    .line 826
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isInBuiness:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method public getDevCode([B)V
    .locals 4

    const/4 v0, 0x0

    .line 973
    iput-boolean v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isGetCode:Z

    .line 974
    iput v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->devCodeSendCount:I

    const/16 v1, 0x100

    new-array v2, v1, [B

    .line 975
    iput-object v2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->argsData:[B

    .line 976
    iget-object v2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->argsData:[B

    array-length v3, p1

    .line 977
    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 976
    invoke-static {p1, v0, v2, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 p1, 0x4

    .line 978
    sput p1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->currentCmd:I

    .line 979
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->generateCmd()V

    return-void
.end method

.method public getExecutorService()Ljava/util/concurrent/ExecutorService;
    .locals 1

    .line 1615
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method public getLastBindDevId()Ljava/lang/String;
    .locals 1

    .line 1727
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->lastBindDevId:Ljava/lang/String;

    return-object v0
.end method

.method public getScanDeviceList()Ljava/util/concurrent/ConcurrentMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/ConcurrentMap<",
            "Ljava/lang/String;",
            "Lcom/yanhua/femv2/device/mode/DeviceInfo;",
            ">;"
        }
    .end annotation

    .line 847
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mDevInfoMap:Ljava/util/concurrent/ConcurrentMap;

    return-object v0
.end method

.method public isConnected()Z
    .locals 1

    .line 1719
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mSocket_6003:Ljava/net/Socket;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/net/Socket;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isFinish()Z
    .locals 1

    .line 472
    iget-boolean v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isFinish:Z

    return v0
.end method

.method public isRuning()Z
    .locals 1

    .line 480
    iget-boolean v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isRuning:Z

    return v0
.end method

.method public isSocketEnable()Z
    .locals 1

    .line 1723
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mSocket_6003:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public myTimeoutCallback(J)V
    .locals 3

    const-wide/32 v0, 0x75bcd15

    cmp-long v2, v0, p1

    if-nez v2, :cond_1

    .line 412
    iget-object p1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isBindTimerStart:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 414
    invoke-static {}, Lcom/yanhua/femv2/utils/AppBuildUtils;->isHardWareDbg()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 417
    :cond_0
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const/4 p2, 0x0

    const-string v0, "udp_dev_bind_state_key"

    .line 418
    invoke-virtual {p1, v0, p2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 419
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->devName:Ljava/lang/String;

    const-string v1, "udp_dev_bind_name_key"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 420
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    iget-byte v0, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mSignal:B

    const-string v1, "udp_dev_bind_signal_key"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putByte(Ljava/lang/String;B)V

    const-string v0, "udp_dev_bind_event"

    .line 421
    invoke-direct {p0, v0, p1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->sendAndroidBroadcast(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 423
    sget-object p1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v0, "\u7ed1\u5b9a\u5df2\u7ecf\u8d85\u65f6\uff08\u8bbe\u5907\u5931\u8054\uff09"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 424
    sget-object p1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 425
    sput p2, Lcom/yanhua/femv2/device/udp/UDPProcessor;->currentCmd:I

    .line 426
    iget-object p1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isBindTimerStart:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_1
    return-void
.end method

.method public netConnected()V
    .locals 2

    .line 395
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/net/HostPot;->isWifiApOpen(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 396
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v1, "wifi\u70ed\u70b9\u5df2\u7ecf\u5f00\u542f\u3002"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 397
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v1, "wifi\u70ed\u70b9\u5df2\u7ecf\u5f00\u542f\u3002"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    .line 398
    iput-boolean v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isNetEnable:Z

    .line 399
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mNetStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 400
    :try_start_0
    sget-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mNetStateLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 401
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x0

    .line 403
    iput-boolean v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isRuning:Z

    .line 404
    sput v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->currentCmd:I

    .line 405
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->start()V

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 401
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1

    :cond_0
    :goto_0
    return-void
.end method

.method public netConnected(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 381
    sget-object p1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string p2, "wifi\u7f51\u7edc\u5df2\u7ecf\u8fde\u4e0a\u3002"

    invoke-static {p1, p2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 382
    sget-object p1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string p2, "wifi\u7f51\u7edc\u5df2\u7ecf\u8fde\u4e0a\u3002"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x1

    .line 383
    iput-boolean p1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isNetEnable:Z

    .line 384
    sget-object p1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mNetStateLock:Ljava/lang/Object;

    monitor-enter p1

    .line 385
    :try_start_0
    sget-object p2, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mNetStateLock:Ljava/lang/Object;

    invoke-virtual {p2}, Ljava/lang/Object;->notifyAll()V

    .line 386
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x0

    .line 388
    iput-boolean p1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isRuning:Z

    .line 389
    sput p1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->currentCmd:I

    .line 390
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->start()V

    return-void

    :catchall_0
    move-exception p2

    .line 386
    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p2
.end method

.method public netDisconnected()V
    .locals 6

    .line 337
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v1, "wifi\u7f51\u7edc\u5df2\u7ecf\u65ad\u5f00\u3002"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 338
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 340
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/DeviceManager;->getDeviceInfo()Lcom/yanhua/femv2/device/mode/DeviceInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceVersionType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    sget-boolean v0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->connected:Z

    if-nez v0, :cond_0

    .line 341
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->closeTcp6003()V

    .line 344
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mDevInfoMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->clear()V

    .line 345
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    const/4 v2, 0x0

    iput-boolean v2, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mConnected:Z

    .line 346
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Lcom/yanhua/femv2/device/DeviceManager;->setDeviceInfo(Lcom/yanhua/femv2/device/mode/DeviceInfo;)V

    .line 348
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->timer:Lcom/my/timer/MyTimer;

    const-wide/32 v4, 0x75bcd15

    invoke-virtual {v0, v4, v5}, Lcom/my/timer/MyTimer;->cancel(J)V

    .line 349
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isBindTimerStart:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 353
    sget v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->currentCmd:I

    if-eqz v0, :cond_4

    const/4 v2, 0x1

    if-eq v0, v2, :cond_3

    if-eq v0, v1, :cond_2

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1

    move-object v0, v3

    goto :goto_0

    :cond_1
    const-string v0, "udp_dev_get_code_event"

    goto :goto_0

    :cond_2
    const-string v0, "udp_dev_unbind_event"

    goto :goto_0

    :cond_3
    const-string v0, "udp_dev_bind_event"

    goto :goto_0

    :cond_4
    const-string v0, "udp_dev_discover_event"

    :goto_0
    if-eqz v0, :cond_5

    .line 369
    invoke-direct {p0, v0, v3}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->sendAndroidBroadcast(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_5
    return-void
.end method

.method public recevSerialPortData([B)V
    .locals 1

    .line 651
    :try_start_0
    array-length v0, p1

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->parseScanDataacdp2([BI)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 654
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public resetDevState()V
    .locals 2

    .line 961
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/DeviceManager;->getDeviceInfo()Lcom/yanhua/femv2/device/mode/DeviceInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 962
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/DeviceManager;->getDeviceInfo()Lcom/yanhua/femv2/device/mode/DeviceInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceVersionType()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x3

    .line 963
    sput v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->currentCmd:I

    .line 964
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->generateCmd()V

    :cond_0
    return-void
.end method

.method public selectBindOrScanDevice()V
    .locals 2

    .line 782
    iget-boolean v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isRuning:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 783
    iput-boolean v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isRuning:Z

    .line 787
    :cond_0
    :try_start_0
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mNetStateLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 788
    :try_start_1
    sget-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mNetStateLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 789
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    :goto_0
    return-void
.end method

.method public setBusinessTag(Z)V
    .locals 1

    .line 823
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isInBuiness:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public start()V
    .locals 3

    .line 659
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v1, "start"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 660
    iget-boolean v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isSocketValidate:Z

    if-nez v0, :cond_0

    .line 661
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v1, "UDP-SOCKET\u65e0\u6548"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 662
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v1, "UDP-SOCKET\u65e0\u6548"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 665
    :cond_0
    iget-boolean v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isRuning:Z

    if-eqz v0, :cond_1

    .line 666
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v1, "start-\u5df2\u7ecfstart"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 667
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v1, "start-\u5df2\u7ecfstart"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 671
    :cond_1
    iget-boolean v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isinittcp6003:Z

    if-eqz v0, :cond_2

    .line 672
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v1, "start-\u5df2\u7ecfstart 2\u4ee3"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 673
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v1, "start-\u5df2\u7ecfstart 2\u4ee3"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2
    const/4 v0, 0x1

    .line 677
    iput-boolean v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isRuning:Z

    .line 678
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mNetStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 679
    :try_start_0
    sget-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v2, "\u542f\u52a8\u53d1\u9001\u6570\u636e(start() )\u3002\u3002\u3002\u3002\u3002\u3002"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 680
    sget-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v2, "\u542f\u52a8\u53d1\u9001\u6570\u636e(start() )\u3002\u3002\u3002\u3002\u3002\u3002"

    invoke-static {v1, v2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 681
    sget-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mNetStateLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 682
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 684
    sget-boolean v0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->connected:Z

    if-nez v0, :cond_3

    .line 686
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/device/udp/UDPProcessor$4;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor$4;-><init>(Lcom/yanhua/femv2/device/udp/UDPProcessor;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 755
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/device/udp/UDPProcessor$5;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor$5;-><init>(Lcom/yanhua/femv2/device/udp/UDPProcessor;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_3
    return-void

    :catchall_0
    move-exception v1

    .line 682
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public stop()V
    .locals 3

    const/4 v0, 0x0

    .line 797
    iput-boolean v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isRuning:Z

    .line 798
    iget-object v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isBindTimerStart:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 799
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->timer:Lcom/my/timer/MyTimer;

    const-wide/32 v1, 0x75bcd15

    invoke-virtual {v0, v1, v2}, Lcom/my/timer/MyTimer;->cancel(J)V

    return-void
.end method

.method public unBindDev()V
    .locals 3

    const-string v0, ""

    .line 917
    iput-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->lastBindDevId:Ljava/lang/String;

    .line 918
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object v0

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->lastBindDevId:Ljava/lang/String;

    const-string v2, "last_bind_dev_id"

    .line 919
    invoke-virtual {v0, v2, v1}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;Ljava/lang/String;)Z

    .line 920
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isBindTimerStart:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 921
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->timer:Lcom/my/timer/MyTimer;

    const-wide/32 v1, 0x75bcd15

    invoke-virtual {v0, v1, v2}, Lcom/my/timer/MyTimer;->cancel(J)V

    const/4 v0, 0x2

    .line 922
    sput v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->currentCmd:I

    .line 923
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->closeTcp6003()V

    .line 924
    invoke-direct {p0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->generateCmd()V

    const-string v0, "udp_dev_unbind_event"

    const/4 v1, 0x0

    .line 925
    invoke-direct {p0, v0, v1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->sendAndroidBroadcast(Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method
