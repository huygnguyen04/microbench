0000000000400b60 <loop>:
  400b60:	mov	w3, w0
  400b64:	mov	w4, #0x4                   	// #4
  400b68:	mov	w2, #0x4022                	// #16418
  400b6c:	movk	w2, #0x1, lsl #16
  400b70:	mov	w1, #0xfff3                	// #65523
  400b74:	movk	w1, #0xfff, lsl #16
  400b78:	lsl	w3, w3, #1
  400b7c:	add	w3, w3, #0x1
  400b80:	and	w3, w3, #0xfff00fff
  400b84:	eor	w3, w3, w2
  400b88:	sdiv	w0, w3, w1
  400b8c:	msub	w0, w0, w1, w3
  400b90:	add	w0, w0, #0x6
  400b94:	add	w3, w0, w0, lsl #2
  400b98:	lsl	w3, w3, #2
  400b9c:	add	w3, w3, #0x1
  400ba0:	and	w3, w3, #0xfff00fff
  400ba4:	eor	w3, w3, w2
  400ba8:	sdiv	w0, w3, w1
  400bac:	msub	w0, w0, w1, w3
  400bb0:	add	w0, w0, #0x6
  400bb4:	add	w3, w0, w0, lsl #2
  400bb8:	lsl	w3, w3, #2
  400bbc:	add	w3, w3, #0x1
  400bc0:	and	w3, w3, #0xfff00fff
  400bc4:	eor	w3, w3, w2
  400bc8:	sdiv	w0, w3, w1
  400bcc:	msub	w0, w0, w1, w3
  400bd0:	add	w0, w0, #0x6
  400bd4:	add	w3, w0, w0, lsl #2
  400bd8:	lsl	w3, w3, #2
  400bdc:	add	w3, w3, #0x1
  400be0:	and	w3, w3, #0xfff00fff
  400be4:	eor	w3, w3, w2
  400be8:	sdiv	w0, w3, w1
  400bec:	msub	w0, w0, w1, w3
  400bf0:	add	w0, w0, #0x6
  400bf4:	add	w3, w0, w0, lsl #2
  400bf8:	lsl	w3, w3, #2
  400bfc:	add	w3, w3, #0x1
  400c00:	and	w3, w3, #0xfff00fff
  400c04:	eor	w3, w3, w2
  400c08:	sdiv	w0, w3, w1
  400c0c:	msub	w0, w0, w1, w3
  400c10:	add	w0, w0, #0x6
  400c14:	add	w3, w0, w0, lsl #2
  400c18:	lsl	w3, w3, #2
  400c1c:	add	w3, w3, #0x1
  400c20:	and	w3, w3, #0xfff00fff
  400c24:	eor	w3, w3, w2
  400c28:	sdiv	w0, w3, w1
  400c2c:	msub	w0, w0, w1, w3
  400c30:	add	w0, w0, #0x6
  400c34:	add	w3, w0, w0, lsl #2
  400c38:	lsl	w3, w3, #2
  400c3c:	add	w3, w3, #0x1
  400c40:	and	w3, w3, #0xfff00fff
  400c44:	eor	w3, w3, w2
  400c48:	sdiv	w0, w3, w1
  400c4c:	msub	w0, w0, w1, w3
  400c50:	add	w0, w0, #0x6
  400c54:	add	w3, w0, w0, lsl #2
  400c58:	lsl	w3, w3, #2
  400c5c:	add	w3, w3, #0x1
  400c60:	and	w3, w3, #0xfff00fff
  400c64:	eor	w3, w3, w2
  400c68:	sdiv	w0, w3, w1
  400c6c:	msub	w0, w0, w1, w3
  400c70:	add	w0, w0, #0x6
  400c74:	add	w3, w0, w0, lsl #2
  400c78:	lsl	w3, w3, #2
  400c7c:	add	w3, w3, #0x1
  400c80:	and	w3, w3, #0xfff00fff
  400c84:	eor	w3, w3, w2
  400c88:	sdiv	w0, w3, w1
  400c8c:	msub	w0, w0, w1, w3
  400c90:	add	w0, w0, #0x6
  400c94:	add	w3, w0, w0, lsl #2
  400c98:	lsl	w3, w3, #2
  400c9c:	add	w3, w3, #0x1
  400ca0:	and	w3, w3, #0xfff00fff
  400ca4:	eor	w3, w3, w2
  400ca8:	sdiv	w0, w3, w1
  400cac:	msub	w0, w0, w1, w3
  400cb0:	add	w0, w0, #0x6
  400cb4:	add	w3, w0, w0, lsl #2
  400cb8:	lsl	w3, w3, #2
  400cbc:	add	w3, w3, #0x1
  400cc0:	and	w3, w3, #0xfff00fff
  400cc4:	eor	w3, w3, w2
  400cc8:	sdiv	w0, w3, w1
  400ccc:	msub	w0, w0, w1, w3
  400cd0:	add	w0, w0, #0x6
  400cd4:	add	w3, w0, w0, lsl #2
  400cd8:	lsl	w3, w3, #2
  400cdc:	add	w3, w3, #0x1
  400ce0:	and	w3, w3, #0xfff00fff
  400ce4:	eor	w3, w3, w2
  400ce8:	sdiv	w0, w3, w1
  400cec:	msub	w0, w0, w1, w3
  400cf0:	add	w0, w0, #0x6
  400cf4:	add	w3, w0, w0, lsl #2
  400cf8:	lsl	w3, w3, #2
  400cfc:	add	w3, w3, #0x1
  400d00:	and	w3, w3, #0xfff00fff
  400d04:	eor	w3, w3, w2
  400d08:	sdiv	w0, w3, w1
  400d0c:	msub	w0, w0, w1, w3
  400d10:	add	w0, w0, #0x6
  400d14:	add	w3, w0, w0, lsl #2
  400d18:	lsl	w3, w3, #2
  400d1c:	add	w3, w3, #0x1
  400d20:	and	w3, w3, #0xfff00fff
  400d24:	eor	w3, w3, w2
  400d28:	sdiv	w0, w3, w1
  400d2c:	msub	w0, w0, w1, w3
  400d30:	add	w0, w0, #0x6
  400d34:	add	w3, w0, w0, lsl #2
  400d38:	lsl	w3, w3, #2
  400d3c:	add	w3, w3, #0x1
  400d40:	and	w3, w3, #0xfff00fff
  400d44:	eor	w3, w3, w2
  400d48:	sdiv	w0, w3, w1
  400d4c:	msub	w0, w0, w1, w3
  400d50:	add	w0, w0, #0x6
  400d54:	add	w3, w0, w0, lsl #2
  400d58:	lsl	w3, w3, #2
  400d5c:	add	w3, w3, #0x1
  400d60:	and	w3, w3, #0xfff00fff
  400d64:	eor	w3, w3, w2
  400d68:	sdiv	w0, w3, w1
  400d6c:	msub	w0, w0, w1, w3
  400d70:	add	w0, w0, #0x6
  400d74:	add	w3, w0, w0, lsl #2
  400d78:	lsl	w3, w3, #2
  400d7c:	add	w3, w3, #0x1
  400d80:	and	w3, w3, #0xfff00fff
  400d84:	eor	w3, w3, w2
  400d88:	sdiv	w0, w3, w1
  400d8c:	msub	w0, w0, w1, w3
  400d90:	add	w0, w0, #0x6
  400d94:	add	w3, w0, w0, lsl #2
  400d98:	lsl	w3, w3, #2
  400d9c:	add	w3, w3, #0x1
  400da0:	and	w3, w3, #0xfff00fff
  400da4:	eor	w3, w3, w2
  400da8:	sdiv	w0, w3, w1
  400dac:	msub	w0, w0, w1, w3
  400db0:	add	w0, w0, #0x6
  400db4:	add	w3, w0, w0, lsl #2
  400db8:	lsl	w3, w3, #2
  400dbc:	add	w3, w3, #0x1
  400dc0:	and	w3, w3, #0xfff00fff
  400dc4:	eor	w3, w3, w2
  400dc8:	sdiv	w0, w3, w1
  400dcc:	msub	w0, w0, w1, w3
  400dd0:	add	w0, w0, #0x6
  400dd4:	add	w3, w0, w0, lsl #2
  400dd8:	lsl	w3, w3, #2
  400ddc:	add	w3, w3, #0x1
  400de0:	and	w3, w3, #0xfff00fff
  400de4:	eor	w3, w3, w2
  400de8:	sdiv	w0, w3, w1
  400dec:	msub	w0, w0, w1, w3
  400df0:	add	w0, w0, #0x6
  400df4:	add	w3, w0, w0, lsl #2
  400df8:	lsl	w3, w3, #2
  400dfc:	add	w3, w3, #0x1
  400e00:	and	w3, w3, #0xfff00fff
  400e04:	eor	w3, w3, w2
  400e08:	sdiv	w0, w3, w1
  400e0c:	msub	w0, w0, w1, w3
  400e10:	add	w0, w0, #0x6
  400e14:	add	w3, w0, w0, lsl #2
  400e18:	lsl	w3, w3, #2
  400e1c:	add	w3, w3, #0x1
  400e20:	and	w3, w3, #0xfff00fff
  400e24:	eor	w3, w3, w2
  400e28:	sdiv	w0, w3, w1
  400e2c:	msub	w0, w0, w1, w3
  400e30:	add	w0, w0, #0x6
  400e34:	add	w3, w0, w0, lsl #2
  400e38:	lsl	w3, w3, #2
  400e3c:	add	w3, w3, #0x1
  400e40:	and	w3, w3, #0xfff00fff
  400e44:	eor	w3, w3, w2
  400e48:	sdiv	w0, w3, w1
  400e4c:	msub	w0, w0, w1, w3
  400e50:	add	w0, w0, #0x6
  400e54:	add	w3, w0, w0, lsl #2
  400e58:	lsl	w3, w3, #2
  400e5c:	add	w3, w3, #0x1
  400e60:	and	w3, w3, #0xfff00fff
  400e64:	eor	w3, w3, w2
  400e68:	sdiv	w0, w3, w1
  400e6c:	msub	w0, w0, w1, w3
  400e70:	add	w0, w0, #0x6
  400e74:	add	w3, w0, w0, lsl #2
  400e78:	lsl	w3, w3, #2
  400e7c:	add	w3, w3, #0x1
  400e80:	and	w3, w3, #0xfff00fff
  400e84:	eor	w3, w3, w2
  400e88:	sdiv	w0, w3, w1
  400e8c:	msub	w0, w0, w1, w3
  400e90:	add	w0, w0, #0x6
  400e94:	add	w3, w0, w0, lsl #2
  400e98:	lsl	w3, w3, #2
  400e9c:	add	w3, w3, #0x1
  400ea0:	and	w3, w3, #0xfff00fff
  400ea4:	eor	w3, w3, w2
  400ea8:	sdiv	w0, w3, w1
  400eac:	msub	w0, w0, w1, w3
  400eb0:	add	w0, w0, #0x6
  400eb4:	add	w3, w0, w0, lsl #2
  400eb8:	lsl	w3, w3, #2
  400ebc:	add	w3, w3, #0x1
  400ec0:	and	w3, w3, #0xfff00fff
  400ec4:	eor	w3, w3, w2
  400ec8:	sdiv	w0, w3, w1
  400ecc:	msub	w0, w0, w1, w3
  400ed0:	add	w0, w0, #0x6
  400ed4:	add	w3, w0, w0, lsl #2
  400ed8:	lsl	w3, w3, #2
  400edc:	add	w3, w3, #0x1
  400ee0:	and	w3, w3, #0xfff00fff
  400ee4:	eor	w3, w3, w2
  400ee8:	sdiv	w0, w3, w1
  400eec:	msub	w0, w0, w1, w3
  400ef0:	add	w0, w0, #0x6
  400ef4:	add	w3, w0, w0, lsl #2
  400ef8:	lsl	w3, w3, #2
  400efc:	add	w3, w3, #0x1
  400f00:	and	w3, w3, #0xfff00fff
  400f04:	eor	w3, w3, w2
  400f08:	sdiv	w0, w3, w1
  400f0c:	msub	w0, w0, w1, w3
  400f10:	add	w0, w0, #0x6
  400f14:	add	w3, w0, w0, lsl #2
  400f18:	lsl	w3, w3, #2
  400f1c:	add	w3, w3, #0x1
  400f20:	and	w3, w3, #0xfff00fff
  400f24:	eor	w3, w3, w2
  400f28:	sdiv	w0, w3, w1
  400f2c:	msub	w0, w0, w1, w3
  400f30:	add	w0, w0, #0x6
  400f34:	add	w3, w0, w0, lsl #2
  400f38:	lsl	w3, w3, #2
  400f3c:	add	w3, w3, #0x1
  400f40:	and	w3, w3, #0xfff00fff
  400f44:	eor	w3, w3, w2
  400f48:	sdiv	w0, w3, w1
  400f4c:	msub	w0, w0, w1, w3
  400f50:	add	w0, w0, #0x6
  400f54:	add	w3, w0, w0, lsl #2
  400f58:	lsl	w3, w3, #2
  400f5c:	add	w3, w3, #0x1
  400f60:	and	w3, w3, #0xfff00fff
  400f64:	eor	w3, w3, w2
  400f68:	sdiv	w0, w3, w1
  400f6c:	msub	w0, w0, w1, w3
  400f70:	add	w0, w0, #0x6
  400f74:	add	w3, w0, w0, lsl #2
  400f78:	lsl	w3, w3, #2
  400f7c:	add	w3, w3, #0x1
  400f80:	and	w3, w3, #0xfff00fff
  400f84:	eor	w3, w3, w2
  400f88:	sdiv	w0, w3, w1
  400f8c:	msub	w0, w0, w1, w3
  400f90:	add	w0, w0, #0x6
  400f94:	add	w3, w0, w0, lsl #2
  400f98:	lsl	w3, w3, #2
  400f9c:	add	w3, w3, #0x1
  400fa0:	and	w3, w3, #0xfff00fff
  400fa4:	eor	w3, w3, w2
  400fa8:	sdiv	w0, w3, w1
  400fac:	msub	w0, w0, w1, w3
  400fb0:	add	w0, w0, #0x6
  400fb4:	add	w3, w0, w0, lsl #2
  400fb8:	lsl	w3, w3, #2
  400fbc:	add	w3, w3, #0x1
  400fc0:	and	w3, w3, #0xfff00fff
  400fc4:	eor	w3, w3, w2
  400fc8:	sdiv	w0, w3, w1
  400fcc:	msub	w0, w0, w1, w3
  400fd0:	add	w0, w0, #0x6
  400fd4:	add	w3, w0, w0, lsl #2
  400fd8:	lsl	w3, w3, #2
  400fdc:	add	w3, w3, #0x1
  400fe0:	and	w3, w3, #0xfff00fff
  400fe4:	eor	w3, w3, w2
  400fe8:	sdiv	w0, w3, w1
  400fec:	msub	w0, w0, w1, w3
  400ff0:	add	w0, w0, #0x6
  400ff4:	add	w3, w0, w0, lsl #2
  400ff8:	lsl	w3, w3, #2
  400ffc:	add	w3, w3, #0x1
  401000:	and	w3, w3, #0xfff00fff
  401004:	eor	w3, w3, w2
  401008:	sdiv	w0, w3, w1
  40100c:	msub	w0, w0, w1, w3
  401010:	add	w0, w0, #0x6
  401014:	add	w3, w0, w0, lsl #2
  401018:	lsl	w3, w3, #2
  40101c:	add	w3, w3, #0x1
  401020:	and	w3, w3, #0xfff00fff
  401024:	eor	w3, w3, w2
  401028:	sdiv	w0, w3, w1
  40102c:	msub	w0, w0, w1, w3
  401030:	add	w0, w0, #0x6
  401034:	add	w3, w0, w0, lsl #2
  401038:	lsl	w3, w3, #2
  40103c:	add	w3, w3, #0x1
  401040:	and	w3, w3, #0xfff00fff
  401044:	eor	w3, w3, w2
  401048:	sdiv	w0, w3, w1
  40104c:	msub	w0, w0, w1, w3
  401050:	add	w0, w0, #0x6
  401054:	add	w3, w0, w0, lsl #2
  401058:	lsl	w3, w3, #2
  40105c:	add	w3, w3, #0x1
  401060:	and	w3, w3, #0xfff00fff
  401064:	eor	w3, w3, w2
  401068:	sdiv	w0, w3, w1
  40106c:	msub	w0, w0, w1, w3
  401070:	add	w0, w0, #0x6
  401074:	add	w3, w0, w0, lsl #2
  401078:	lsl	w3, w3, #2
  40107c:	add	w3, w3, #0x1
  401080:	and	w3, w3, #0xfff00fff
  401084:	eor	w3, w3, w2
  401088:	sdiv	w0, w3, w1
  40108c:	msub	w0, w0, w1, w3
  401090:	add	w0, w0, #0x6
  401094:	add	w3, w0, w0, lsl #2
  401098:	lsl	w3, w3, #2
  40109c:	add	w3, w3, #0x1
  4010a0:	and	w3, w3, #0xfff00fff
  4010a4:	eor	w3, w3, w2
  4010a8:	sdiv	w0, w3, w1
  4010ac:	msub	w0, w0, w1, w3
  4010b0:	add	w0, w0, #0x6
  4010b4:	add	w3, w0, w0, lsl #2
  4010b8:	lsl	w3, w3, #2
  4010bc:	add	w3, w3, #0x1
  4010c0:	and	w3, w3, #0xfff00fff
  4010c4:	eor	w3, w3, w2
  4010c8:	sdiv	w0, w3, w1
  4010cc:	msub	w0, w0, w1, w3
  4010d0:	add	w0, w0, #0x6
  4010d4:	add	w3, w0, w0, lsl #2
  4010d8:	lsl	w3, w3, #2
  4010dc:	add	w3, w3, #0x1
  4010e0:	and	w3, w3, #0xfff00fff
  4010e4:	eor	w3, w3, w2
  4010e8:	sdiv	w0, w3, w1
  4010ec:	msub	w0, w0, w1, w3
  4010f0:	add	w0, w0, #0x6
  4010f4:	add	w3, w0, w0, lsl #2
  4010f8:	lsl	w3, w3, #2
  4010fc:	add	w3, w3, #0x1
  401100:	and	w3, w3, #0xfff00fff
  401104:	eor	w3, w3, w2
  401108:	sdiv	w0, w3, w1
  40110c:	msub	w0, w0, w1, w3
  401110:	add	w0, w0, #0x6
  401114:	add	w3, w0, w0, lsl #2
  401118:	lsl	w3, w3, #2
  40111c:	add	w3, w3, #0x1
  401120:	and	w3, w3, #0xfff00fff
  401124:	eor	w3, w3, w2
  401128:	sdiv	w0, w3, w1
  40112c:	msub	w0, w0, w1, w3
  401130:	add	w0, w0, #0x6
  401134:	add	w3, w0, w0, lsl #2
  401138:	lsl	w3, w3, #2
  40113c:	add	w3, w3, #0x1
  401140:	and	w3, w3, #0xfff00fff
  401144:	eor	w3, w3, w2
  401148:	sdiv	w0, w3, w1
  40114c:	msub	w0, w0, w1, w3
  401150:	add	w0, w0, #0x6
  401154:	add	w3, w0, w0, lsl #2
  401158:	lsl	w3, w3, #2
  40115c:	add	w3, w3, #0x1
  401160:	and	w3, w3, #0xfff00fff
  401164:	eor	w3, w3, w2
  401168:	sdiv	w0, w3, w1
  40116c:	msub	w0, w0, w1, w3
  401170:	add	w0, w0, #0x6
  401174:	add	w3, w0, w0, lsl #2
  401178:	lsl	w3, w3, #2
  40117c:	add	w3, w3, #0x1
  401180:	and	w3, w3, #0xfff00fff
  401184:	eor	w3, w3, w2
  401188:	sdiv	w0, w3, w1
  40118c:	msub	w0, w0, w1, w3
  401190:	add	w0, w0, #0x6
  401194:	add	w3, w0, w0, lsl #2
  401198:	lsl	w3, w3, #2
  40119c:	add	w3, w3, #0x1
  4011a0:	and	w3, w3, #0xfff00fff
  4011a4:	eor	w3, w3, w2
  4011a8:	sdiv	w0, w3, w1
  4011ac:	msub	w0, w0, w1, w3
  4011b0:	add	w0, w0, #0x6
  4011b4:	add	w3, w0, w0, lsl #2
  4011b8:	lsl	w3, w3, #2
  4011bc:	add	w3, w3, #0x1
  4011c0:	and	w3, w3, #0xfff00fff
  4011c4:	eor	w3, w3, w2
  4011c8:	sdiv	w0, w3, w1
  4011cc:	msub	w0, w0, w1, w3
  4011d0:	add	w0, w0, #0x6
  4011d4:	add	w3, w0, w0, lsl #2
  4011d8:	lsl	w3, w3, #2
  4011dc:	add	w3, w3, #0x1
  4011e0:	and	w3, w3, #0xfff00fff
  4011e4:	eor	w3, w3, w2
  4011e8:	sdiv	w0, w3, w1
  4011ec:	msub	w0, w0, w1, w3
  4011f0:	add	w0, w0, #0x6
  4011f4:	add	w3, w0, w0, lsl #2
  4011f8:	lsl	w3, w3, #2
  4011fc:	add	w3, w3, #0x1
  401200:	and	w3, w3, #0xfff00fff
  401204:	eor	w3, w3, w2
  401208:	sdiv	w0, w3, w1
  40120c:	msub	w0, w0, w1, w3
  401210:	add	w0, w0, #0x6
  401214:	add	w3, w0, w0, lsl #2
  401218:	lsl	w3, w3, #2
  40121c:	add	w3, w3, #0x1
  401220:	and	w3, w3, #0xfff00fff
  401224:	eor	w3, w3, w2
  401228:	sdiv	w0, w3, w1
  40122c:	msub	w0, w0, w1, w3
  401230:	add	w0, w0, #0x6
  401234:	add	w3, w0, w0, lsl #2
  401238:	lsl	w3, w3, #2
  40123c:	add	w3, w3, #0x1
  401240:	and	w3, w3, #0xfff00fff
  401244:	eor	w3, w3, w2
  401248:	sdiv	w0, w3, w1
  40124c:	msub	w0, w0, w1, w3
  401250:	add	w0, w0, #0x6
  401254:	add	w3, w0, w0, lsl #2
  401258:	lsl	w3, w3, #2
  40125c:	add	w3, w3, #0x1
  401260:	and	w3, w3, #0xfff00fff
  401264:	eor	w3, w3, w2
  401268:	sdiv	w0, w3, w1
  40126c:	msub	w0, w0, w1, w3
  401270:	add	w0, w0, #0x6
  401274:	add	w3, w0, w0, lsl #2
  401278:	lsl	w3, w3, #2
  40127c:	add	w3, w3, #0x1
  401280:	and	w3, w3, #0xfff00fff
  401284:	eor	w3, w3, w2
  401288:	sdiv	w0, w3, w1
  40128c:	msub	w0, w0, w1, w3
  401290:	add	w0, w0, #0x6
  401294:	add	w3, w0, w0, lsl #2
  401298:	lsl	w3, w3, #2
  40129c:	add	w3, w3, #0x1
  4012a0:	and	w3, w3, #0xfff00fff
  4012a4:	eor	w3, w3, w2
  4012a8:	sdiv	w0, w3, w1
  4012ac:	msub	w0, w0, w1, w3
  4012b0:	add	w0, w0, #0x6
  4012b4:	add	w3, w0, w0, lsl #2
  4012b8:	lsl	w3, w3, #2
  4012bc:	add	w3, w3, #0x1
  4012c0:	and	w3, w3, #0xfff00fff
  4012c4:	eor	w3, w3, w2
  4012c8:	sdiv	w0, w3, w1
  4012cc:	msub	w0, w0, w1, w3
  4012d0:	add	w0, w0, #0x6
  4012d4:	add	w3, w0, w0, lsl #2
  4012d8:	lsl	w3, w3, #2
  4012dc:	add	w3, w3, #0x1
  4012e0:	and	w3, w3, #0xfff00fff
  4012e4:	eor	w3, w3, w2
  4012e8:	sdiv	w0, w3, w1
  4012ec:	msub	w0, w0, w1, w3
  4012f0:	add	w0, w0, #0x6
  4012f4:	add	w3, w0, w0, lsl #2
  4012f8:	lsl	w3, w3, #2
  4012fc:	add	w3, w3, #0x1
  401300:	and	w3, w3, #0xfff00fff
  401304:	eor	w3, w3, w2
  401308:	sdiv	w0, w3, w1
  40130c:	msub	w0, w0, w1, w3
  401310:	add	w0, w0, #0x6
  401314:	add	w3, w0, w0, lsl #2
  401318:	lsl	w3, w3, #2
  40131c:	add	w3, w3, #0x1
  401320:	and	w3, w3, #0xfff00fff
  401324:	eor	w3, w3, w2
  401328:	sdiv	w0, w3, w1
  40132c:	msub	w0, w0, w1, w3
  401330:	add	w0, w0, #0x6
  401334:	add	w3, w0, w0, lsl #2
  401338:	lsl	w3, w3, #2
  40133c:	add	w3, w3, #0x1
  401340:	and	w3, w3, #0xfff00fff
  401344:	eor	w3, w3, w2
  401348:	sdiv	w0, w3, w1
  40134c:	msub	w0, w0, w1, w3
  401350:	add	w0, w0, #0x6
  401354:	add	w3, w0, w0, lsl #2
  401358:	lsl	w3, w3, #2
  40135c:	add	w3, w3, #0x1
  401360:	and	w3, w3, #0xfff00fff
  401364:	eor	w3, w3, w2
  401368:	sdiv	w0, w3, w1
  40136c:	msub	w0, w0, w1, w3
  401370:	add	w0, w0, #0x6
  401374:	add	w3, w0, w0, lsl #2
  401378:	lsl	w3, w3, #2
  40137c:	add	w3, w3, #0x1
  401380:	and	w3, w3, #0xfff00fff
  401384:	eor	w3, w3, w2
  401388:	sdiv	w0, w3, w1
  40138c:	msub	w0, w0, w1, w3
  401390:	add	w0, w0, #0x6
  401394:	add	w3, w0, w0, lsl #2
  401398:	lsl	w3, w3, #2
  40139c:	add	w3, w3, #0x1
  4013a0:	and	w3, w3, #0xfff00fff
  4013a4:	eor	w3, w3, w2
  4013a8:	sdiv	w0, w3, w1
  4013ac:	msub	w0, w0, w1, w3
  4013b0:	add	w0, w0, #0x6
  4013b4:	add	w3, w0, w0, lsl #2
  4013b8:	lsl	w3, w3, #2
  4013bc:	add	w3, w3, #0x1
  4013c0:	and	w3, w3, #0xfff00fff
  4013c4:	eor	w3, w3, w2
  4013c8:	sdiv	w0, w3, w1
  4013cc:	msub	w0, w0, w1, w3
  4013d0:	add	w0, w0, #0x6
  4013d4:	add	w3, w0, w0, lsl #2
  4013d8:	lsl	w3, w3, #2
  4013dc:	add	w3, w3, #0x1
  4013e0:	and	w3, w3, #0xfff00fff
  4013e4:	eor	w3, w3, w2
  4013e8:	sdiv	w0, w3, w1
  4013ec:	msub	w0, w0, w1, w3
  4013f0:	add	w0, w0, #0x6
  4013f4:	add	w3, w0, w0, lsl #2
  4013f8:	lsl	w3, w3, #2
  4013fc:	add	w3, w3, #0x1
  401400:	and	w3, w3, #0xfff00fff
  401404:	eor	w3, w3, w2
  401408:	sdiv	w0, w3, w1
  40140c:	msub	w0, w0, w1, w3
  401410:	add	w0, w0, #0x6
  401414:	add	w3, w0, w0, lsl #2
  401418:	lsl	w3, w3, #2
  40141c:	add	w3, w3, #0x1
  401420:	and	w3, w3, #0xfff00fff
  401424:	eor	w3, w3, w2
  401428:	sdiv	w0, w3, w1
  40142c:	msub	w0, w0, w1, w3
  401430:	add	w0, w0, #0x6
  401434:	add	w3, w0, w0, lsl #2
  401438:	lsl	w3, w3, #2
  40143c:	add	w3, w3, #0x1
  401440:	and	w3, w3, #0xfff00fff
  401444:	eor	w3, w3, w2
  401448:	sdiv	w0, w3, w1
  40144c:	msub	w0, w0, w1, w3
  401450:	add	w0, w0, #0x6
  401454:	add	w3, w0, w0, lsl #2
  401458:	lsl	w3, w3, #2
  40145c:	add	w3, w3, #0x1
  401460:	and	w3, w3, #0xfff00fff
  401464:	eor	w3, w3, w2
  401468:	sdiv	w0, w3, w1
  40146c:	msub	w0, w0, w1, w3
  401470:	add	w0, w0, #0x6
  401474:	add	w3, w0, w0, lsl #2
  401478:	lsl	w3, w3, #2
  40147c:	add	w3, w3, #0x1
  401480:	and	w3, w3, #0xfff00fff
  401484:	eor	w3, w3, w2
  401488:	sdiv	w0, w3, w1
  40148c:	msub	w0, w0, w1, w3
  401490:	add	w0, w0, #0x6
  401494:	add	w3, w0, w0, lsl #2
  401498:	lsl	w3, w3, #2
  40149c:	add	w3, w3, #0x1
  4014a0:	and	w3, w3, #0xfff00fff
  4014a4:	eor	w3, w3, w2
  4014a8:	sdiv	w0, w3, w1
  4014ac:	msub	w0, w0, w1, w3
  4014b0:	add	w0, w0, #0x6
  4014b4:	add	w3, w0, w0, lsl #2
  4014b8:	lsl	w3, w3, #2
  4014bc:	add	w3, w3, #0x1
  4014c0:	and	w3, w3, #0xfff00fff
  4014c4:	eor	w3, w3, w2
  4014c8:	sdiv	w0, w3, w1
  4014cc:	msub	w0, w0, w1, w3
  4014d0:	add	w0, w0, #0x6
  4014d4:	add	w3, w0, w0, lsl #2
  4014d8:	lsl	w3, w3, #2
  4014dc:	add	w3, w3, #0x1
  4014e0:	and	w3, w3, #0xfff00fff
  4014e4:	eor	w3, w3, w2
  4014e8:	sdiv	w0, w3, w1
  4014ec:	msub	w0, w0, w1, w3
  4014f0:	add	w0, w0, #0x6
  4014f4:	add	w3, w0, w0, lsl #2
  4014f8:	lsl	w3, w3, #2
  4014fc:	add	w3, w3, #0x1
  401500:	and	w3, w3, #0xfff00fff
  401504:	eor	w3, w3, w2
  401508:	sdiv	w0, w3, w1
  40150c:	msub	w0, w0, w1, w3
  401510:	add	w0, w0, #0x6
  401514:	add	w3, w0, w0, lsl #2
  401518:	lsl	w3, w3, #2
  40151c:	add	w3, w3, #0x1
  401520:	and	w3, w3, #0xfff00fff
  401524:	eor	w3, w3, w2
  401528:	sdiv	w0, w3, w1
  40152c:	msub	w0, w0, w1, w3
  401530:	add	w0, w0, #0x6
  401534:	add	w3, w0, w0, lsl #2
  401538:	lsl	w3, w3, #2
  40153c:	add	w3, w3, #0x1
  401540:	and	w3, w3, #0xfff00fff
  401544:	eor	w3, w3, w2
  401548:	sdiv	w0, w3, w1
  40154c:	msub	w0, w0, w1, w3
  401550:	add	w0, w0, #0x6
  401554:	add	w3, w0, w0, lsl #2
  401558:	lsl	w3, w3, #2
  40155c:	add	w3, w3, #0x1
  401560:	and	w3, w3, #0xfff00fff
  401564:	eor	w3, w3, w2
  401568:	sdiv	w0, w3, w1
  40156c:	msub	w0, w0, w1, w3
  401570:	add	w0, w0, #0x6
  401574:	add	w3, w0, w0, lsl #2
  401578:	lsl	w3, w3, #2
  40157c:	add	w3, w3, #0x1
  401580:	and	w3, w3, #0xfff00fff
  401584:	eor	w3, w3, w2
  401588:	sdiv	w0, w3, w1
  40158c:	msub	w0, w0, w1, w3
  401590:	add	w0, w0, #0x6
  401594:	add	w3, w0, w0, lsl #2
  401598:	lsl	w3, w3, #2
  40159c:	add	w3, w3, #0x1
  4015a0:	and	w3, w3, #0xfff00fff
  4015a4:	eor	w3, w3, w2
  4015a8:	sdiv	w0, w3, w1
  4015ac:	msub	w0, w0, w1, w3
  4015b0:	add	w0, w0, #0x6
  4015b4:	add	w3, w0, w0, lsl #2
  4015b8:	lsl	w3, w3, #2
  4015bc:	add	w3, w3, #0x1
  4015c0:	and	w3, w3, #0xfff00fff
  4015c4:	eor	w3, w3, w2
  4015c8:	sdiv	w0, w3, w1
  4015cc:	msub	w0, w0, w1, w3
  4015d0:	add	w0, w0, #0x6
  4015d4:	add	w3, w0, w0, lsl #2
  4015d8:	lsl	w3, w3, #2
  4015dc:	add	w3, w3, #0x1
  4015e0:	and	w3, w3, #0xfff00fff
  4015e4:	eor	w3, w3, w2
  4015e8:	sdiv	w0, w3, w1
  4015ec:	msub	w0, w0, w1, w3
  4015f0:	add	w0, w0, #0x6
  4015f4:	add	w3, w0, w0, lsl #2
  4015f8:	lsl	w3, w3, #2
  4015fc:	add	w3, w3, #0x1
  401600:	and	w3, w3, #0xfff00fff
  401604:	eor	w3, w3, w2
  401608:	sdiv	w0, w3, w1
  40160c:	msub	w0, w0, w1, w3
  401610:	add	w0, w0, #0x6
  401614:	add	w3, w0, w0, lsl #2
  401618:	lsl	w3, w3, #2
  40161c:	add	w3, w3, #0x1
  401620:	and	w3, w3, #0xfff00fff
  401624:	eor	w3, w3, w2
  401628:	sdiv	w0, w3, w1
  40162c:	msub	w0, w0, w1, w3
  401630:	add	w0, w0, #0x6
  401634:	add	w3, w0, w0, lsl #2
  401638:	lsl	w3, w3, #2
  40163c:	add	w3, w3, #0x1
  401640:	and	w3, w3, #0xfff00fff
  401644:	eor	w3, w3, w2
  401648:	sdiv	w0, w3, w1
  40164c:	msub	w0, w0, w1, w3
  401650:	add	w0, w0, #0x6
  401654:	add	w3, w0, w0, lsl #2
  401658:	lsl	w3, w3, #2
  40165c:	add	w3, w3, #0x1
  401660:	and	w3, w3, #0xfff00fff
  401664:	eor	w3, w3, w2
  401668:	sdiv	w0, w3, w1
  40166c:	msub	w0, w0, w1, w3
  401670:	add	w0, w0, #0x6
  401674:	add	w3, w0, w0, lsl #2
  401678:	lsl	w3, w3, #2
  40167c:	add	w3, w3, #0x1
  401680:	and	w3, w3, #0xfff00fff
  401684:	eor	w3, w3, w2
  401688:	sdiv	w0, w3, w1
  40168c:	msub	w0, w0, w1, w3
  401690:	add	w0, w0, #0x6
  401694:	add	w3, w0, w0, lsl #2
  401698:	lsl	w3, w3, #2
  40169c:	add	w3, w3, #0x1
  4016a0:	and	w3, w3, #0xfff00fff
  4016a4:	eor	w3, w3, w2
  4016a8:	sdiv	w0, w3, w1
  4016ac:	msub	w0, w0, w1, w3
  4016b0:	add	w0, w0, #0x6
  4016b4:	add	w3, w0, w0, lsl #2
  4016b8:	lsl	w3, w3, #2
  4016bc:	add	w3, w3, #0x1
  4016c0:	and	w3, w3, #0xfff00fff
  4016c4:	eor	w3, w3, w2
  4016c8:	sdiv	w0, w3, w1
  4016cc:	msub	w0, w0, w1, w3
  4016d0:	add	w0, w0, #0x6
  4016d4:	add	w3, w0, w0, lsl #2
  4016d8:	lsl	w3, w3, #2
  4016dc:	add	w3, w3, #0x1
  4016e0:	and	w3, w3, #0xfff00fff
  4016e4:	eor	w3, w3, w2
  4016e8:	sdiv	w0, w3, w1
  4016ec:	msub	w0, w0, w1, w3
  4016f0:	add	w0, w0, #0x6
  4016f4:	add	w3, w0, w0, lsl #2
  4016f8:	lsl	w3, w3, #2
  4016fc:	add	w3, w3, #0x1
  401700:	and	w3, w3, #0xfff00fff
  401704:	eor	w3, w3, w2
  401708:	sdiv	w0, w3, w1
  40170c:	msub	w0, w0, w1, w3
  401710:	add	w0, w0, #0x6
  401714:	add	w3, w0, w0, lsl #2
  401718:	lsl	w3, w3, #2
  40171c:	add	w3, w3, #0x1
  401720:	and	w3, w3, #0xfff00fff
  401724:	eor	w3, w3, w2
  401728:	sdiv	w0, w3, w1
  40172c:	msub	w0, w0, w1, w3
  401730:	add	w0, w0, #0x6
  401734:	add	w3, w0, w0, lsl #2
  401738:	lsl	w3, w3, #2
  40173c:	add	w3, w3, #0x1
  401740:	and	w3, w3, #0xfff00fff
  401744:	eor	w3, w3, w2
  401748:	sdiv	w0, w3, w1
  40174c:	msub	w0, w0, w1, w3
  401750:	add	w0, w0, #0x6
  401754:	add	w3, w0, w0, lsl #2
  401758:	lsl	w3, w3, #2
  40175c:	add	w3, w3, #0x1
  401760:	and	w3, w3, #0xfff00fff
  401764:	eor	w3, w3, w2
  401768:	sdiv	w0, w3, w1
  40176c:	msub	w0, w0, w1, w3
  401770:	add	w0, w0, #0x6
  401774:	add	w3, w0, w0, lsl #2
  401778:	lsl	w3, w3, #2
  40177c:	add	w3, w3, #0x1
  401780:	and	w3, w3, #0xfff00fff
  401784:	eor	w3, w3, w2
  401788:	sdiv	w0, w3, w1
  40178c:	msub	w0, w0, w1, w3
  401790:	add	w0, w0, #0x6
  401794:	add	w3, w0, w0, lsl #2
  401798:	lsl	w3, w3, #2
  40179c:	add	w3, w3, #0x1
  4017a0:	and	w3, w3, #0xfff00fff
  4017a4:	eor	w3, w3, w2
  4017a8:	sdiv	w0, w3, w1
  4017ac:	msub	w0, w0, w1, w3
  4017b0:	add	w0, w0, #0x6
  4017b4:	add	w3, w0, w0, lsl #2
  4017b8:	lsl	w3, w3, #2
  4017bc:	add	w3, w3, #0x1
  4017c0:	and	w3, w3, #0xfff00fff
  4017c4:	eor	w3, w3, w2
  4017c8:	sdiv	w0, w3, w1
  4017cc:	msub	w0, w0, w1, w3
  4017d0:	add	w0, w0, #0x6
  4017d4:	add	w3, w0, w0, lsl #2
  4017d8:	lsl	w3, w3, #2
  4017dc:	add	w3, w3, #0x1
  4017e0:	and	w3, w3, #0xfff00fff
  4017e4:	eor	w3, w3, w2
  4017e8:	sdiv	w0, w3, w1
  4017ec:	msub	w0, w0, w1, w3
  4017f0:	add	w0, w0, #0x6
  4017f4:	add	w3, w0, w0, lsl #2
  4017f8:	lsl	w3, w3, #2
  4017fc:	add	w3, w3, #0x1
  401800:	and	w3, w3, #0xfff00fff
  401804:	eor	w3, w3, w2
  401808:	sdiv	w0, w3, w1
  40180c:	msub	w0, w0, w1, w3
  401810:	add	w0, w0, #0x6
  401814:	add	w3, w0, w0, lsl #2
  401818:	lsl	w3, w3, #2
  40181c:	add	w3, w3, #0x1
  401820:	and	w3, w3, #0xfff00fff
  401824:	eor	w3, w3, w2
  401828:	sdiv	w0, w3, w1
  40182c:	msub	w0, w0, w1, w3
  401830:	add	w0, w0, #0x6
  401834:	add	w3, w0, w0, lsl #2
  401838:	lsl	w3, w3, #2
  40183c:	add	w3, w3, #0x1
  401840:	and	w3, w3, #0xfff00fff
  401844:	eor	w3, w3, w2
  401848:	sdiv	w0, w3, w1
  40184c:	msub	w0, w0, w1, w3
  401850:	add	w0, w0, #0x6
  401854:	add	w3, w0, w0, lsl #2
  401858:	lsl	w3, w3, #2
  40185c:	add	w3, w3, #0x1
  401860:	and	w3, w3, #0xfff00fff
  401864:	eor	w3, w3, w2
  401868:	sdiv	w0, w3, w1
  40186c:	msub	w0, w0, w1, w3
  401870:	add	w0, w0, #0x6
  401874:	add	w3, w0, w0, lsl #2
  401878:	lsl	w3, w3, #2
  40187c:	add	w3, w3, #0x1
  401880:	and	w3, w3, #0xfff00fff
  401884:	eor	w3, w3, w2
  401888:	sdiv	w0, w3, w1
  40188c:	msub	w0, w0, w1, w3
  401890:	add	w0, w0, #0x6
  401894:	add	w3, w0, w0, lsl #2
  401898:	lsl	w3, w3, #2
  40189c:	add	w3, w3, #0x1
  4018a0:	and	w3, w3, #0xfff00fff
  4018a4:	eor	w3, w3, w2
  4018a8:	sdiv	w0, w3, w1
  4018ac:	msub	w0, w0, w1, w3
  4018b0:	add	w0, w0, #0x6
  4018b4:	add	w3, w0, w0, lsl #2
  4018b8:	lsl	w3, w3, #2
  4018bc:	add	w3, w3, #0x1
  4018c0:	and	w3, w3, #0xfff00fff
  4018c4:	eor	w3, w3, w2
  4018c8:	sdiv	w0, w3, w1
  4018cc:	msub	w0, w0, w1, w3
  4018d0:	add	w0, w0, #0x6
  4018d4:	add	w3, w0, w0, lsl #2
  4018d8:	lsl	w3, w3, #2
  4018dc:	add	w3, w3, #0x1
  4018e0:	and	w3, w3, #0xfff00fff
  4018e4:	eor	w3, w3, w2
  4018e8:	sdiv	w0, w3, w1
  4018ec:	msub	w0, w0, w1, w3
  4018f0:	add	w0, w0, #0x6
  4018f4:	add	w3, w0, w0, lsl #2
  4018f8:	lsl	w3, w3, #2
  4018fc:	add	w3, w3, #0x1
  401900:	and	w3, w3, #0xfff00fff
  401904:	eor	w3, w3, w2
  401908:	sdiv	w0, w3, w1
  40190c:	msub	w0, w0, w1, w3
  401910:	add	w0, w0, #0x6
  401914:	add	w3, w0, w0, lsl #2
  401918:	lsl	w3, w3, #2
  40191c:	add	w3, w3, #0x1
  401920:	and	w3, w3, #0xfff00fff
  401924:	eor	w3, w3, w2
  401928:	sdiv	w0, w3, w1
  40192c:	msub	w0, w0, w1, w3
  401930:	add	w0, w0, #0x6
  401934:	add	w3, w0, w0, lsl #2
  401938:	lsl	w3, w3, #2
  40193c:	add	w3, w3, #0x1
  401940:	and	w3, w3, #0xfff00fff
  401944:	eor	w3, w3, w2
  401948:	sdiv	w0, w3, w1
  40194c:	msub	w0, w0, w1, w3
  401950:	add	w0, w0, #0x6
  401954:	add	w3, w0, w0, lsl #2
  401958:	lsl	w3, w3, #2
  40195c:	add	w3, w3, #0x1
  401960:	and	w3, w3, #0xfff00fff
  401964:	eor	w3, w3, w2
  401968:	sdiv	w0, w3, w1
  40196c:	msub	w0, w0, w1, w3
  401970:	add	w0, w0, #0x6
  401974:	add	w3, w0, w0, lsl #2
  401978:	lsl	w3, w3, #2
  40197c:	add	w3, w3, #0x1
  401980:	and	w3, w3, #0xfff00fff
  401984:	eor	w3, w3, w2
  401988:	sdiv	w0, w3, w1
  40198c:	msub	w0, w0, w1, w3
  401990:	add	w0, w0, #0x6
  401994:	add	w3, w0, w0, lsl #2
  401998:	lsl	w3, w3, #2
  40199c:	add	w3, w3, #0x1
  4019a0:	and	w3, w3, #0xfff00fff
  4019a4:	eor	w3, w3, w2
  4019a8:	sdiv	w0, w3, w1
  4019ac:	msub	w0, w0, w1, w3
  4019b0:	add	w0, w0, #0x6
  4019b4:	add	w3, w0, w0, lsl #2
  4019b8:	lsl	w3, w3, #2
  4019bc:	add	w3, w3, #0x1
  4019c0:	and	w3, w3, #0xfff00fff
  4019c4:	eor	w3, w3, w2
  4019c8:	sdiv	w0, w3, w1
  4019cc:	msub	w0, w0, w1, w3
  4019d0:	add	w0, w0, #0x6
  4019d4:	add	w3, w0, w0, lsl #2
  4019d8:	lsl	w3, w3, #2
  4019dc:	add	w3, w3, #0x1
  4019e0:	and	w3, w3, #0xfff00fff
  4019e4:	eor	w3, w3, w2
  4019e8:	sdiv	w0, w3, w1
  4019ec:	msub	w0, w0, w1, w3
  4019f0:	add	w0, w0, #0x6
  4019f4:	add	w3, w0, w0, lsl #2
  4019f8:	lsl	w3, w3, #2
  4019fc:	add	w3, w3, #0x1
  401a00:	and	w3, w3, #0xfff00fff
  401a04:	eor	w3, w3, w2
  401a08:	sdiv	w0, w3, w1
  401a0c:	msub	w0, w0, w1, w3
  401a10:	add	w0, w0, #0x6
  401a14:	add	w3, w0, w0, lsl #2
  401a18:	lsl	w3, w3, #2
  401a1c:	add	w3, w3, #0x1
  401a20:	and	w3, w3, #0xfff00fff
  401a24:	eor	w3, w3, w2
  401a28:	sdiv	w0, w3, w1
  401a2c:	msub	w0, w0, w1, w3
  401a30:	add	w0, w0, #0x6
  401a34:	add	w3, w0, w0, lsl #2
  401a38:	lsl	w3, w3, #2
  401a3c:	add	w3, w3, #0x1
  401a40:	and	w3, w3, #0xfff00fff
  401a44:	eor	w3, w3, w2
  401a48:	sdiv	w0, w3, w1
  401a4c:	msub	w0, w0, w1, w3
  401a50:	add	w0, w0, #0x6
  401a54:	add	w3, w0, w0, lsl #2
  401a58:	lsl	w3, w3, #2
  401a5c:	add	w3, w3, #0x1
  401a60:	and	w3, w3, #0xfff00fff
  401a64:	eor	w3, w3, w2
  401a68:	sdiv	w0, w3, w1
  401a6c:	msub	w0, w0, w1, w3
  401a70:	add	w0, w0, #0x6
  401a74:	add	w3, w0, w0, lsl #2
  401a78:	lsl	w3, w3, #2
  401a7c:	add	w3, w3, #0x1
  401a80:	and	w3, w3, #0xfff00fff
  401a84:	eor	w3, w3, w2
  401a88:	sdiv	w0, w3, w1
  401a8c:	msub	w0, w0, w1, w3
  401a90:	add	w0, w0, #0x6
  401a94:	add	w3, w0, w0, lsl #2
  401a98:	lsl	w3, w3, #2
  401a9c:	add	w3, w3, #0x1
  401aa0:	and	w3, w3, #0xfff00fff
  401aa4:	eor	w3, w3, w2
  401aa8:	sdiv	w0, w3, w1
  401aac:	msub	w0, w0, w1, w3
  401ab0:	add	w0, w0, #0x6
  401ab4:	add	w3, w0, w0, lsl #2
  401ab8:	lsl	w3, w3, #2
  401abc:	add	w3, w3, #0x1
  401ac0:	and	w3, w3, #0xfff00fff
  401ac4:	eor	w3, w3, w2
  401ac8:	sdiv	w0, w3, w1
  401acc:	msub	w0, w0, w1, w3
  401ad0:	add	w0, w0, #0x6
  401ad4:	add	w3, w0, w0, lsl #2
  401ad8:	lsl	w3, w3, #2
  401adc:	add	w3, w3, #0x1
  401ae0:	and	w3, w3, #0xfff00fff
  401ae4:	eor	w3, w3, w2
  401ae8:	sdiv	w0, w3, w1
  401aec:	msub	w0, w0, w1, w3
  401af0:	add	w0, w0, #0x6
  401af4:	add	w3, w0, w0, lsl #2
  401af8:	lsl	w3, w3, #2
  401afc:	add	w3, w3, #0x1
  401b00:	and	w3, w3, #0xfff00fff
  401b04:	eor	w3, w3, w2
  401b08:	sdiv	w0, w3, w1
  401b0c:	msub	w0, w0, w1, w3
  401b10:	add	w0, w0, #0x6
  401b14:	add	w3, w0, w0, lsl #2
  401b18:	lsl	w3, w3, #2
  401b1c:	add	w3, w3, #0x1
  401b20:	and	w3, w3, #0xfff00fff
  401b24:	eor	w3, w3, w2
  401b28:	sdiv	w0, w3, w1
  401b2c:	msub	w0, w0, w1, w3
  401b30:	add	w0, w0, #0x6
  401b34:	add	w3, w0, w0, lsl #2
  401b38:	lsl	w3, w3, #2
  401b3c:	add	w3, w3, #0x1
  401b40:	and	w3, w3, #0xfff00fff
  401b44:	eor	w3, w3, w2
  401b48:	sdiv	w0, w3, w1
  401b4c:	msub	w0, w0, w1, w3
  401b50:	add	w0, w0, #0x6
  401b54:	add	w3, w0, w0, lsl #2
  401b58:	lsl	w3, w3, #2
  401b5c:	add	w3, w3, #0x1
  401b60:	and	w3, w3, #0xfff00fff
  401b64:	eor	w3, w3, w2
  401b68:	sdiv	w0, w3, w1
  401b6c:	msub	w0, w0, w1, w3
  401b70:	add	w0, w0, #0x6
  401b74:	add	w3, w0, w0, lsl #2
  401b78:	lsl	w3, w3, #2
  401b7c:	add	w3, w3, #0x1
  401b80:	and	w3, w3, #0xfff00fff
  401b84:	eor	w3, w3, w2
  401b88:	sdiv	w0, w3, w1
  401b8c:	msub	w0, w0, w1, w3
  401b90:	add	w0, w0, #0x6
  401b94:	add	w3, w0, w0, lsl #2
  401b98:	lsl	w3, w3, #2
  401b9c:	add	w3, w3, #0x1
  401ba0:	and	w3, w3, #0xfff00fff
  401ba4:	eor	w3, w3, w2
  401ba8:	sdiv	w0, w3, w1
  401bac:	msub	w0, w0, w1, w3
  401bb0:	add	w0, w0, #0x6
  401bb4:	add	w3, w0, w0, lsl #2
  401bb8:	lsl	w3, w3, #2
  401bbc:	add	w3, w3, #0x1
  401bc0:	and	w3, w3, #0xfff00fff
  401bc4:	eor	w3, w3, w2
  401bc8:	sdiv	w0, w3, w1
  401bcc:	msub	w0, w0, w1, w3
  401bd0:	add	w0, w0, #0x6
  401bd4:	add	w3, w0, w0, lsl #2
  401bd8:	lsl	w3, w3, #2
  401bdc:	add	w3, w3, #0x1
  401be0:	and	w3, w3, #0xfff00fff
  401be4:	eor	w3, w3, w2
  401be8:	sdiv	w0, w3, w1
  401bec:	msub	w0, w0, w1, w3
  401bf0:	add	w0, w0, #0x6
  401bf4:	add	w3, w0, w0, lsl #2
  401bf8:	lsl	w3, w3, #2
  401bfc:	add	w3, w3, #0x1
  401c00:	and	w3, w3, #0xfff00fff
  401c04:	eor	w3, w3, w2
  401c08:	sdiv	w0, w3, w1
  401c0c:	msub	w0, w0, w1, w3
  401c10:	add	w0, w0, #0x6
  401c14:	add	w3, w0, w0, lsl #2
  401c18:	lsl	w3, w3, #2
  401c1c:	add	w3, w3, #0x1
  401c20:	and	w3, w3, #0xfff00fff
  401c24:	eor	w3, w3, w2
  401c28:	sdiv	w0, w3, w1
  401c2c:	msub	w0, w0, w1, w3
  401c30:	add	w0, w0, #0x6
  401c34:	add	w3, w0, w0, lsl #2
  401c38:	lsl	w3, w3, #2
  401c3c:	add	w3, w3, #0x1
  401c40:	and	w3, w3, #0xfff00fff
  401c44:	eor	w3, w3, w2
  401c48:	sdiv	w0, w3, w1
  401c4c:	msub	w0, w0, w1, w3
  401c50:	add	w0, w0, #0x6
  401c54:	add	w3, w0, w0, lsl #2
  401c58:	lsl	w3, w3, #2
  401c5c:	add	w3, w3, #0x1
  401c60:	and	w3, w3, #0xfff00fff
  401c64:	eor	w3, w3, w2
  401c68:	sdiv	w0, w3, w1
  401c6c:	msub	w0, w0, w1, w3
  401c70:	add	w0, w0, #0x6
  401c74:	add	w3, w0, w0, lsl #2
  401c78:	lsl	w3, w3, #2
  401c7c:	add	w3, w3, #0x1
  401c80:	and	w3, w3, #0xfff00fff
  401c84:	eor	w3, w3, w2
  401c88:	sdiv	w0, w3, w1
  401c8c:	msub	w0, w0, w1, w3
  401c90:	add	w0, w0, #0x6
  401c94:	add	w3, w0, w0, lsl #2
  401c98:	lsl	w3, w3, #2
  401c9c:	add	w3, w3, #0x1
  401ca0:	and	w3, w3, #0xfff00fff
  401ca4:	eor	w3, w3, w2
  401ca8:	sdiv	w0, w3, w1
  401cac:	msub	w0, w0, w1, w3
  401cb0:	add	w0, w0, #0x6
  401cb4:	add	w3, w0, w0, lsl #2
  401cb8:	lsl	w3, w3, #2
  401cbc:	add	w3, w3, #0x1
  401cc0:	and	w3, w3, #0xfff00fff
  401cc4:	eor	w3, w3, w2
  401cc8:	sdiv	w0, w3, w1
  401ccc:	msub	w0, w0, w1, w3
  401cd0:	add	w0, w0, #0x6
  401cd4:	add	w3, w0, w0, lsl #2
  401cd8:	lsl	w3, w3, #2
  401cdc:	add	w3, w3, #0x1
  401ce0:	and	w3, w3, #0xfff00fff
  401ce4:	eor	w3, w3, w2
  401ce8:	sdiv	w0, w3, w1
  401cec:	msub	w0, w0, w1, w3
  401cf0:	add	w0, w0, #0x6
  401cf4:	add	w3, w0, w0, lsl #2
  401cf8:	lsl	w3, w3, #2
  401cfc:	add	w3, w3, #0x1
  401d00:	and	w3, w3, #0xfff00fff
  401d04:	eor	w3, w3, w2
  401d08:	sdiv	w0, w3, w1
  401d0c:	msub	w0, w0, w1, w3
  401d10:	add	w0, w0, #0x6
  401d14:	add	w3, w0, w0, lsl #2
  401d18:	lsl	w3, w3, #2
  401d1c:	add	w3, w3, #0x1
  401d20:	and	w3, w3, #0xfff00fff
  401d24:	eor	w3, w3, w2
  401d28:	sdiv	w0, w3, w1
  401d2c:	msub	w0, w0, w1, w3
  401d30:	add	w0, w0, #0x6
  401d34:	add	w3, w0, w0, lsl #2
  401d38:	lsl	w3, w3, #2
  401d3c:	add	w3, w3, #0x1
  401d40:	and	w3, w3, #0xfff00fff
  401d44:	eor	w3, w3, w2
  401d48:	sdiv	w0, w3, w1
  401d4c:	msub	w0, w0, w1, w3
  401d50:	add	w0, w0, #0x6
  401d54:	add	w3, w0, w0, lsl #2
  401d58:	lsl	w3, w3, #2
  401d5c:	add	w3, w3, #0x1
  401d60:	and	w3, w3, #0xfff00fff
  401d64:	eor	w3, w3, w2
  401d68:	sdiv	w0, w3, w1
  401d6c:	msub	w0, w0, w1, w3
  401d70:	add	w0, w0, #0x6
  401d74:	add	w3, w0, w0, lsl #2
  401d78:	lsl	w3, w3, #2
  401d7c:	add	w3, w3, #0x1
  401d80:	and	w3, w3, #0xfff00fff
  401d84:	eor	w3, w3, w2
  401d88:	sdiv	w0, w3, w1
  401d8c:	msub	w0, w0, w1, w3
  401d90:	add	w0, w0, #0x6
  401d94:	add	w3, w0, w0, lsl #2
  401d98:	lsl	w3, w3, #2
  401d9c:	add	w3, w3, #0x1
  401da0:	and	w3, w3, #0xfff00fff
  401da4:	eor	w3, w3, w2
  401da8:	sdiv	w0, w3, w1
  401dac:	msub	w0, w0, w1, w3
  401db0:	add	w0, w0, #0x6
  401db4:	add	w3, w0, w0, lsl #2
  401db8:	lsl	w3, w3, #2
  401dbc:	add	w3, w3, #0x1
  401dc0:	and	w3, w3, #0xfff00fff
  401dc4:	eor	w3, w3, w2
  401dc8:	sdiv	w0, w3, w1
  401dcc:	msub	w0, w0, w1, w3
  401dd0:	add	w0, w0, #0x6
  401dd4:	add	w3, w0, w0, lsl #2
  401dd8:	lsl	w3, w3, #2
  401ddc:	add	w3, w3, #0x1
  401de0:	and	w3, w3, #0xfff00fff
  401de4:	eor	w3, w3, w2
  401de8:	sdiv	w0, w3, w1
  401dec:	msub	w0, w0, w1, w3
  401df0:	add	w0, w0, #0x6
  401df4:	add	w3, w0, w0, lsl #2
  401df8:	lsl	w3, w3, #2
  401dfc:	add	w3, w3, #0x1
  401e00:	and	w3, w3, #0xfff00fff
  401e04:	eor	w3, w3, w2
  401e08:	sdiv	w0, w3, w1
  401e0c:	msub	w0, w0, w1, w3
  401e10:	add	w0, w0, #0x6
  401e14:	add	w3, w0, w0, lsl #2
  401e18:	lsl	w3, w3, #2
  401e1c:	add	w3, w3, #0x1
  401e20:	and	w3, w3, #0xfff00fff
  401e24:	eor	w3, w3, w2
  401e28:	sdiv	w0, w3, w1
  401e2c:	msub	w0, w0, w1, w3
  401e30:	add	w0, w0, #0x6
  401e34:	add	w3, w0, w0, lsl #2
  401e38:	lsl	w3, w3, #2
  401e3c:	add	w3, w3, #0x1
  401e40:	and	w3, w3, #0xfff00fff
  401e44:	eor	w3, w3, w2
  401e48:	sdiv	w0, w3, w1
  401e4c:	msub	w0, w0, w1, w3
  401e50:	add	w0, w0, #0x6
  401e54:	add	w3, w0, w0, lsl #2
  401e58:	lsl	w3, w3, #2
  401e5c:	add	w3, w3, #0x1
  401e60:	and	w3, w3, #0xfff00fff
  401e64:	eor	w3, w3, w2
  401e68:	sdiv	w0, w3, w1
  401e6c:	msub	w0, w0, w1, w3
  401e70:	add	w0, w0, #0x6
  401e74:	add	w3, w0, w0, lsl #2
  401e78:	lsl	w3, w3, #2
  401e7c:	add	w3, w3, #0x1
  401e80:	and	w3, w3, #0xfff00fff
  401e84:	eor	w3, w3, w2
  401e88:	sdiv	w0, w3, w1
  401e8c:	msub	w0, w0, w1, w3
  401e90:	add	w0, w0, #0x6
  401e94:	add	w3, w0, w0, lsl #2
  401e98:	lsl	w3, w3, #2
  401e9c:	add	w3, w3, #0x1
  401ea0:	and	w3, w3, #0xfff00fff
  401ea4:	eor	w3, w3, w2
  401ea8:	sdiv	w0, w3, w1
  401eac:	msub	w0, w0, w1, w3
  401eb0:	add	w0, w0, #0x6
  401eb4:	add	w3, w0, w0, lsl #2
  401eb8:	lsl	w3, w3, #2
  401ebc:	add	w3, w3, #0x1
  401ec0:	and	w3, w3, #0xfff00fff
  401ec4:	eor	w3, w3, w2
  401ec8:	sdiv	w0, w3, w1
  401ecc:	msub	w0, w0, w1, w3
  401ed0:	add	w0, w0, #0x6
  401ed4:	add	w3, w0, w0, lsl #2
  401ed8:	lsl	w3, w3, #2
  401edc:	add	w3, w3, #0x1
  401ee0:	and	w3, w3, #0xfff00fff
  401ee4:	eor	w3, w3, w2
  401ee8:	sdiv	w0, w3, w1
  401eec:	msub	w0, w0, w1, w3
  401ef0:	add	w0, w0, #0x6
  401ef4:	add	w3, w0, w0, lsl #2
  401ef8:	lsl	w3, w3, #2
  401efc:	add	w3, w3, #0x1
  401f00:	and	w3, w3, #0xfff00fff
  401f04:	eor	w3, w3, w2
  401f08:	sdiv	w0, w3, w1
  401f0c:	msub	w0, w0, w1, w3
  401f10:	add	w0, w0, #0x6
  401f14:	add	w3, w0, w0, lsl #2
  401f18:	lsl	w3, w3, #2
  401f1c:	add	w3, w3, #0x1
  401f20:	and	w3, w3, #0xfff00fff
  401f24:	eor	w3, w3, w2
  401f28:	sdiv	w0, w3, w1
  401f2c:	msub	w0, w0, w1, w3
  401f30:	add	w0, w0, #0x6
  401f34:	add	w3, w0, w0, lsl #2
  401f38:	lsl	w3, w3, #2
  401f3c:	add	w3, w3, #0x1
  401f40:	and	w3, w3, #0xfff00fff
  401f44:	eor	w3, w3, w2
  401f48:	sdiv	w0, w3, w1
  401f4c:	msub	w0, w0, w1, w3
  401f50:	add	w0, w0, #0x6
  401f54:	add	w3, w0, w0, lsl #2
  401f58:	lsl	w3, w3, #2
  401f5c:	add	w3, w3, #0x1
  401f60:	and	w3, w3, #0xfff00fff
  401f64:	eor	w3, w3, w2
  401f68:	sdiv	w0, w3, w1
  401f6c:	msub	w0, w0, w1, w3
  401f70:	add	w0, w0, #0x6
  401f74:	add	w3, w0, w0, lsl #2
  401f78:	lsl	w3, w3, #2
  401f7c:	add	w3, w3, #0x1
  401f80:	and	w3, w3, #0xfff00fff
  401f84:	eor	w3, w3, w2
  401f88:	sdiv	w0, w3, w1
  401f8c:	msub	w0, w0, w1, w3
  401f90:	add	w0, w0, #0x6
  401f94:	add	w3, w0, w0, lsl #2
  401f98:	lsl	w3, w3, #2
  401f9c:	add	w3, w3, #0x1
  401fa0:	and	w3, w3, #0xfff00fff
  401fa4:	eor	w3, w3, w2
  401fa8:	sdiv	w0, w3, w1
  401fac:	msub	w0, w0, w1, w3
  401fb0:	add	w0, w0, #0x6
  401fb4:	add	w3, w0, w0, lsl #2
  401fb8:	lsl	w3, w3, #2
  401fbc:	add	w3, w3, #0x1
  401fc0:	and	w3, w3, #0xfff00fff
  401fc4:	eor	w3, w3, w2
  401fc8:	sdiv	w0, w3, w1
  401fcc:	msub	w0, w0, w1, w3
  401fd0:	add	w0, w0, #0x6
  401fd4:	add	w3, w0, w0, lsl #2
  401fd8:	lsl	w3, w3, #2
  401fdc:	add	w3, w3, #0x1
  401fe0:	and	w3, w3, #0xfff00fff
  401fe4:	eor	w3, w3, w2
  401fe8:	sdiv	w0, w3, w1
  401fec:	msub	w0, w0, w1, w3
  401ff0:	add	w0, w0, #0x6
  401ff4:	add	w3, w0, w0, lsl #2
  401ff8:	lsl	w3, w3, #2
  401ffc:	add	w3, w3, #0x1
  402000:	and	w3, w3, #0xfff00fff
  402004:	eor	w3, w3, w2
  402008:	sdiv	w0, w3, w1
  40200c:	msub	w0, w0, w1, w3
  402010:	add	w0, w0, #0x6
  402014:	add	w3, w0, w0, lsl #2
  402018:	lsl	w3, w3, #2
  40201c:	add	w3, w3, #0x1
  402020:	and	w3, w3, #0xfff00fff
  402024:	eor	w3, w3, w2
  402028:	sdiv	w0, w3, w1
  40202c:	msub	w0, w0, w1, w3
  402030:	add	w0, w0, #0x6
  402034:	add	w3, w0, w0, lsl #2
  402038:	lsl	w3, w3, #2
  40203c:	add	w3, w3, #0x1
  402040:	and	w3, w3, #0xfff00fff
  402044:	eor	w3, w3, w2
  402048:	sdiv	w0, w3, w1
  40204c:	msub	w0, w0, w1, w3
  402050:	add	w0, w0, #0x6
  402054:	add	w3, w0, w0, lsl #2
  402058:	lsl	w3, w3, #2
  40205c:	add	w3, w3, #0x1
  402060:	and	w3, w3, #0xfff00fff
  402064:	eor	w3, w3, w2
  402068:	sdiv	w0, w3, w1
  40206c:	msub	w0, w0, w1, w3
  402070:	add	w0, w0, #0x6
  402074:	add	w3, w0, w0, lsl #2
  402078:	lsl	w3, w3, #2
  40207c:	add	w3, w3, #0x1
  402080:	and	w3, w3, #0xfff00fff
  402084:	eor	w3, w3, w2
  402088:	sdiv	w0, w3, w1
  40208c:	msub	w0, w0, w1, w3
  402090:	add	w0, w0, #0x6
  402094:	add	w3, w0, w0, lsl #2
  402098:	lsl	w3, w3, #2
  40209c:	add	w3, w3, #0x1
  4020a0:	and	w3, w3, #0xfff00fff
  4020a4:	eor	w3, w3, w2
  4020a8:	sdiv	w0, w3, w1
  4020ac:	msub	w0, w0, w1, w3
  4020b0:	add	w0, w0, #0x6
  4020b4:	add	w3, w0, w0, lsl #2
  4020b8:	lsl	w3, w3, #2
  4020bc:	add	w3, w3, #0x1
  4020c0:	and	w3, w3, #0xfff00fff
  4020c4:	eor	w3, w3, w2
  4020c8:	sdiv	w0, w3, w1
  4020cc:	msub	w0, w0, w1, w3
  4020d0:	add	w0, w0, #0x6
  4020d4:	add	w3, w0, w0, lsl #2
  4020d8:	lsl	w3, w3, #2
  4020dc:	add	w3, w3, #0x1
  4020e0:	and	w3, w3, #0xfff00fff
  4020e4:	eor	w3, w3, w2
  4020e8:	sdiv	w0, w3, w1
  4020ec:	msub	w0, w0, w1, w3
  4020f0:	add	w0, w0, #0x6
  4020f4:	add	w3, w0, w0, lsl #2
  4020f8:	lsl	w3, w3, #2
  4020fc:	add	w3, w3, #0x1
  402100:	and	w3, w3, #0xfff00fff
  402104:	eor	w3, w3, w2
  402108:	sdiv	w0, w3, w1
  40210c:	msub	w0, w0, w1, w3
  402110:	add	w0, w0, #0x6
  402114:	add	w3, w0, w0, lsl #2
  402118:	lsl	w3, w3, #2
  40211c:	add	w3, w3, #0x1
  402120:	and	w3, w3, #0xfff00fff
  402124:	eor	w3, w3, w2
  402128:	sdiv	w0, w3, w1
  40212c:	msub	w0, w0, w1, w3
  402130:	add	w0, w0, #0x6
  402134:	add	w3, w0, w0, lsl #2
  402138:	lsl	w3, w3, #2
  40213c:	add	w3, w3, #0x1
  402140:	and	w3, w3, #0xfff00fff
  402144:	eor	w3, w3, w2
  402148:	sdiv	w0, w3, w1
  40214c:	msub	w0, w0, w1, w3
  402150:	add	w0, w0, #0x6
  402154:	add	w3, w0, w0, lsl #2
  402158:	lsl	w3, w3, #2
  40215c:	add	w3, w3, #0x1
  402160:	and	w3, w3, #0xfff00fff
  402164:	eor	w3, w3, w2
  402168:	sdiv	w0, w3, w1
  40216c:	msub	w0, w0, w1, w3
  402170:	add	w0, w0, #0x6
  402174:	add	w3, w0, w0, lsl #2
  402178:	lsl	w3, w3, #2
  40217c:	add	w3, w3, #0x1
  402180:	and	w3, w3, #0xfff00fff
  402184:	eor	w3, w3, w2
  402188:	sdiv	w0, w3, w1
  40218c:	msub	w0, w0, w1, w3
  402190:	add	w0, w0, #0x6
  402194:	add	w3, w0, w0, lsl #2
  402198:	lsl	w3, w3, #2
  40219c:	add	w3, w3, #0x1
  4021a0:	and	w3, w3, #0xfff00fff
  4021a4:	eor	w3, w3, w2
  4021a8:	sdiv	w0, w3, w1
  4021ac:	msub	w0, w0, w1, w3
  4021b0:	add	w0, w0, #0x6
  4021b4:	add	w3, w0, w0, lsl #2
  4021b8:	lsl	w3, w3, #2
  4021bc:	add	w3, w3, #0x1
  4021c0:	and	w3, w3, #0xfff00fff
  4021c4:	eor	w3, w3, w2
  4021c8:	sdiv	w0, w3, w1
  4021cc:	msub	w0, w0, w1, w3
  4021d0:	add	w0, w0, #0x6
  4021d4:	add	w3, w0, w0, lsl #2
  4021d8:	lsl	w3, w3, #2
  4021dc:	add	w3, w3, #0x1
  4021e0:	and	w3, w3, #0xfff00fff
  4021e4:	eor	w3, w3, w2
  4021e8:	sdiv	w0, w3, w1
  4021ec:	msub	w0, w0, w1, w3
  4021f0:	add	w0, w0, #0x6
  4021f4:	add	w3, w0, w0, lsl #2
  4021f8:	lsl	w3, w3, #2
  4021fc:	add	w3, w3, #0x1
  402200:	and	w3, w3, #0xfff00fff
  402204:	eor	w3, w3, w2
  402208:	sdiv	w0, w3, w1
  40220c:	msub	w0, w0, w1, w3
  402210:	add	w0, w0, #0x6
  402214:	add	w3, w0, w0, lsl #2
  402218:	lsl	w3, w3, #2
  40221c:	add	w3, w3, #0x1
  402220:	and	w3, w3, #0xfff00fff
  402224:	eor	w3, w3, w2
  402228:	sdiv	w0, w3, w1
  40222c:	msub	w0, w0, w1, w3
  402230:	add	w0, w0, #0x6
  402234:	add	w3, w0, w0, lsl #2
  402238:	lsl	w3, w3, #2
  40223c:	add	w3, w3, #0x1
  402240:	and	w3, w3, #0xfff00fff
  402244:	eor	w3, w3, w2
  402248:	sdiv	w0, w3, w1
  40224c:	msub	w0, w0, w1, w3
  402250:	add	w0, w0, #0x6
  402254:	add	w3, w0, w0, lsl #2
  402258:	lsl	w3, w3, #2
  40225c:	add	w3, w3, #0x1
  402260:	and	w3, w3, #0xfff00fff
  402264:	eor	w3, w3, w2
  402268:	sdiv	w0, w3, w1
  40226c:	msub	w0, w0, w1, w3
  402270:	add	w0, w0, #0x6
  402274:	add	w3, w0, w0, lsl #2
  402278:	lsl	w3, w3, #2
  40227c:	add	w3, w3, #0x1
  402280:	and	w3, w3, #0xfff00fff
  402284:	eor	w3, w3, w2
  402288:	sdiv	w0, w3, w1
  40228c:	msub	w0, w0, w1, w3
  402290:	add	w0, w0, #0x6
  402294:	add	w3, w0, w0, lsl #2
  402298:	lsl	w3, w3, #2
  40229c:	add	w3, w3, #0x1
  4022a0:	and	w3, w3, #0xfff00fff
  4022a4:	eor	w3, w3, w2
  4022a8:	sdiv	w0, w3, w1
  4022ac:	msub	w0, w0, w1, w3
  4022b0:	add	w0, w0, #0x6
  4022b4:	add	w3, w0, w0, lsl #2
  4022b8:	lsl	w3, w3, #2
  4022bc:	add	w3, w3, #0x1
  4022c0:	and	w3, w3, #0xfff00fff
  4022c4:	eor	w3, w3, w2
  4022c8:	sdiv	w0, w3, w1
  4022cc:	msub	w0, w0, w1, w3
  4022d0:	add	w0, w0, #0x6
  4022d4:	add	w3, w0, w0, lsl #2
  4022d8:	lsl	w3, w3, #2
  4022dc:	add	w3, w3, #0x1
  4022e0:	and	w3, w3, #0xfff00fff
  4022e4:	eor	w3, w3, w2
  4022e8:	sdiv	w0, w3, w1
  4022ec:	msub	w0, w0, w1, w3
  4022f0:	add	w0, w0, #0x6
  4022f4:	add	w3, w0, w0, lsl #2
  4022f8:	lsl	w3, w3, #2
  4022fc:	add	w3, w3, #0x1
  402300:	and	w3, w3, #0xfff00fff
  402304:	eor	w3, w3, w2
  402308:	sdiv	w0, w3, w1
  40230c:	msub	w0, w0, w1, w3
  402310:	add	w0, w0, #0x6
  402314:	add	w3, w0, w0, lsl #2
  402318:	lsl	w3, w3, #2
  40231c:	add	w3, w3, #0x1
  402320:	and	w3, w3, #0xfff00fff
  402324:	eor	w3, w3, w2
  402328:	sdiv	w0, w3, w1
  40232c:	msub	w0, w0, w1, w3
  402330:	add	w0, w0, #0x6
  402334:	add	w3, w0, w0, lsl #2
  402338:	lsl	w3, w3, #2
  40233c:	add	w3, w3, #0x1
  402340:	and	w3, w3, #0xfff00fff
  402344:	eor	w3, w3, w2
  402348:	sdiv	w0, w3, w1
  40234c:	msub	w0, w0, w1, w3
  402350:	add	w0, w0, #0x6
  402354:	add	w3, w0, w0, lsl #2
  402358:	lsl	w3, w3, #2
  40235c:	add	w3, w3, #0x1
  402360:	and	w3, w3, #0xfff00fff
  402364:	eor	w3, w3, w2
  402368:	sdiv	w0, w3, w1
  40236c:	msub	w0, w0, w1, w3
  402370:	add	w0, w0, #0x6
  402374:	add	w3, w0, w0, lsl #2
  402378:	lsl	w3, w3, #2
  40237c:	add	w3, w3, #0x1
  402380:	and	w3, w3, #0xfff00fff
  402384:	eor	w3, w3, w2
  402388:	sdiv	w0, w3, w1
  40238c:	msub	w0, w0, w1, w3
  402390:	add	w0, w0, #0x6
  402394:	add	w3, w0, w0, lsl #2
  402398:	lsl	w3, w3, #2
  40239c:	add	w3, w3, #0x1
  4023a0:	and	w3, w3, #0xfff00fff
  4023a4:	eor	w3, w3, w2
  4023a8:	sdiv	w0, w3, w1
  4023ac:	msub	w0, w0, w1, w3
  4023b0:	add	w0, w0, #0x6
  4023b4:	add	w3, w0, w0, lsl #2
  4023b8:	lsl	w3, w3, #2
  4023bc:	add	w3, w3, #0x1
  4023c0:	and	w3, w3, #0xfff00fff
  4023c4:	eor	w3, w3, w2
  4023c8:	sdiv	w0, w3, w1
  4023cc:	msub	w0, w0, w1, w3
  4023d0:	add	w0, w0, #0x6
  4023d4:	add	w3, w0, w0, lsl #2
  4023d8:	lsl	w3, w3, #2
  4023dc:	add	w3, w3, #0x1
  4023e0:	and	w3, w3, #0xfff00fff
  4023e4:	eor	w3, w3, w2
  4023e8:	sdiv	w0, w3, w1
  4023ec:	msub	w0, w0, w1, w3
  4023f0:	add	w0, w0, #0x6
  4023f4:	add	w3, w0, w0, lsl #2
  4023f8:	lsl	w3, w3, #2
  4023fc:	add	w3, w3, #0x1
  402400:	and	w3, w3, #0xfff00fff
  402404:	eor	w3, w3, w2
  402408:	sdiv	w0, w3, w1
  40240c:	msub	w0, w0, w1, w3
  402410:	add	w0, w0, #0x6
  402414:	add	w3, w0, w0, lsl #2
  402418:	lsl	w3, w3, #2
  40241c:	add	w3, w3, #0x1
  402420:	and	w3, w3, #0xfff00fff
  402424:	eor	w3, w3, w2
  402428:	sdiv	w0, w3, w1
  40242c:	msub	w0, w0, w1, w3
  402430:	add	w0, w0, #0x6
  402434:	add	w3, w0, w0, lsl #2
  402438:	lsl	w3, w3, #2
  40243c:	add	w3, w3, #0x1
  402440:	and	w3, w3, #0xfff00fff
  402444:	eor	w3, w3, w2
  402448:	sdiv	w0, w3, w1
  40244c:	msub	w0, w0, w1, w3
  402450:	add	w0, w0, #0x6
  402454:	add	w3, w0, w0, lsl #2
  402458:	lsl	w3, w3, #2
  40245c:	add	w3, w3, #0x1
  402460:	and	w3, w3, #0xfff00fff
  402464:	eor	w3, w3, w2
  402468:	sdiv	w0, w3, w1
  40246c:	msub	w0, w0, w1, w3
  402470:	add	w0, w0, #0x6
  402474:	add	w3, w0, w0, lsl #2
  402478:	lsl	w3, w3, #2
  40247c:	add	w3, w3, #0x1
  402480:	and	w3, w3, #0xfff00fff
  402484:	eor	w3, w3, w2
  402488:	sdiv	w0, w3, w1
  40248c:	msub	w0, w0, w1, w3
  402490:	add	w0, w0, #0x6
  402494:	add	w3, w0, w0, lsl #2
  402498:	lsl	w3, w3, #2
  40249c:	add	w3, w3, #0x1
  4024a0:	and	w3, w3, #0xfff00fff
  4024a4:	eor	w3, w3, w2
  4024a8:	sdiv	w0, w3, w1
  4024ac:	msub	w0, w0, w1, w3
  4024b0:	add	w0, w0, #0x6
  4024b4:	add	w3, w0, w0, lsl #2
  4024b8:	lsl	w3, w3, #2
  4024bc:	add	w3, w3, #0x1
  4024c0:	and	w3, w3, #0xfff00fff
  4024c4:	eor	w3, w3, w2
  4024c8:	sdiv	w0, w3, w1
  4024cc:	msub	w0, w0, w1, w3
  4024d0:	add	w0, w0, #0x6
  4024d4:	add	w3, w0, w0, lsl #2
  4024d8:	lsl	w3, w3, #2
  4024dc:	add	w3, w3, #0x1
  4024e0:	and	w3, w3, #0xfff00fff
  4024e4:	eor	w3, w3, w2
  4024e8:	sdiv	w0, w3, w1
  4024ec:	msub	w0, w0, w1, w3
  4024f0:	add	w0, w0, #0x6
  4024f4:	add	w3, w0, w0, lsl #2
  4024f8:	lsl	w3, w3, #2
  4024fc:	add	w3, w3, #0x1
  402500:	and	w3, w3, #0xfff00fff
  402504:	eor	w3, w3, w2
  402508:	sdiv	w0, w3, w1
  40250c:	msub	w0, w0, w1, w3
  402510:	add	w0, w0, #0x6
  402514:	add	w3, w0, w0, lsl #2
  402518:	lsl	w3, w3, #2
  40251c:	add	w3, w3, #0x1
  402520:	and	w3, w3, #0xfff00fff
  402524:	eor	w3, w3, w2
  402528:	sdiv	w0, w3, w1
  40252c:	msub	w0, w0, w1, w3
  402530:	add	w0, w0, #0x6
  402534:	add	w3, w0, w0, lsl #2
  402538:	lsl	w3, w3, #2
  40253c:	add	w3, w3, #0x1
  402540:	and	w3, w3, #0xfff00fff
  402544:	eor	w3, w3, w2
  402548:	sdiv	w0, w3, w1
  40254c:	msub	w0, w0, w1, w3
  402550:	add	w0, w0, #0x6
  402554:	add	w3, w0, w0, lsl #2
  402558:	lsl	w3, w3, #2
  40255c:	add	w3, w3, #0x1
  402560:	and	w3, w3, #0xfff00fff
  402564:	eor	w3, w3, w2
  402568:	sdiv	w0, w3, w1
  40256c:	msub	w0, w0, w1, w3
  402570:	add	w0, w0, #0x6
  402574:	add	w3, w0, w0, lsl #2
  402578:	lsl	w3, w3, #2
  40257c:	add	w3, w3, #0x1
  402580:	and	w3, w3, #0xfff00fff
  402584:	eor	w3, w3, w2
  402588:	sdiv	w0, w3, w1
  40258c:	msub	w0, w0, w1, w3
  402590:	add	w0, w0, #0x6
  402594:	add	w3, w0, w0, lsl #2
  402598:	lsl	w3, w3, #2
  40259c:	add	w3, w3, #0x1
  4025a0:	and	w3, w3, #0xfff00fff
  4025a4:	eor	w3, w3, w2
  4025a8:	sdiv	w0, w3, w1
  4025ac:	msub	w0, w0, w1, w3
  4025b0:	add	w0, w0, #0x6
  4025b4:	add	w3, w0, w0, lsl #2
  4025b8:	lsl	w3, w3, #2
  4025bc:	add	w3, w3, #0x1
  4025c0:	and	w3, w3, #0xfff00fff
  4025c4:	eor	w3, w3, w2
  4025c8:	sdiv	w0, w3, w1
  4025cc:	msub	w0, w0, w1, w3
  4025d0:	add	w0, w0, #0x6
  4025d4:	add	w3, w0, w0, lsl #2
  4025d8:	lsl	w3, w3, #2
  4025dc:	add	w3, w3, #0x1
  4025e0:	and	w3, w3, #0xfff00fff
  4025e4:	eor	w3, w3, w2
  4025e8:	sdiv	w0, w3, w1
  4025ec:	msub	w0, w0, w1, w3
  4025f0:	add	w0, w0, #0x6
  4025f4:	add	w3, w0, w0, lsl #2
  4025f8:	lsl	w3, w3, #2
  4025fc:	add	w3, w3, #0x1
  402600:	and	w3, w3, #0xfff00fff
  402604:	eor	w3, w3, w2
  402608:	sdiv	w0, w3, w1
  40260c:	msub	w0, w0, w1, w3
  402610:	add	w0, w0, #0x6
  402614:	add	w3, w0, w0, lsl #2
  402618:	lsl	w3, w3, #2
  40261c:	add	w3, w3, #0x1
  402620:	and	w3, w3, #0xfff00fff
  402624:	eor	w3, w3, w2
  402628:	sdiv	w0, w3, w1
  40262c:	msub	w0, w0, w1, w3
  402630:	add	w0, w0, #0x6
  402634:	add	w3, w0, w0, lsl #2
  402638:	lsl	w3, w3, #2
  40263c:	add	w3, w3, #0x1
  402640:	and	w3, w3, #0xfff00fff
  402644:	eor	w3, w3, w2
  402648:	sdiv	w0, w3, w1
  40264c:	msub	w0, w0, w1, w3
  402650:	add	w0, w0, #0x6
  402654:	add	w3, w0, w0, lsl #2
  402658:	lsl	w3, w3, #2
  40265c:	add	w3, w3, #0x1
  402660:	and	w3, w3, #0xfff00fff
  402664:	eor	w3, w3, w2
  402668:	sdiv	w0, w3, w1
  40266c:	msub	w0, w0, w1, w3
  402670:	add	w0, w0, #0x6
  402674:	add	w3, w0, w0, lsl #2
  402678:	lsl	w3, w3, #2
  40267c:	add	w3, w3, #0x1
  402680:	and	w3, w3, #0xfff00fff
  402684:	eor	w3, w3, w2
  402688:	sdiv	w0, w3, w1
  40268c:	msub	w0, w0, w1, w3
  402690:	add	w0, w0, #0x6
  402694:	add	w3, w0, w0, lsl #2
  402698:	lsl	w3, w3, #2
  40269c:	add	w3, w3, #0x1
  4026a0:	and	w3, w3, #0xfff00fff
  4026a4:	eor	w3, w3, w2
  4026a8:	sdiv	w0, w3, w1
  4026ac:	msub	w0, w0, w1, w3
  4026b0:	add	w0, w0, #0x6
  4026b4:	add	w3, w0, w0, lsl #2
  4026b8:	lsl	w3, w3, #2
  4026bc:	add	w3, w3, #0x1
  4026c0:	and	w3, w3, #0xfff00fff
  4026c4:	eor	w3, w3, w2
  4026c8:	sdiv	w0, w3, w1
  4026cc:	msub	w0, w0, w1, w3
  4026d0:	add	w0, w0, #0x6
  4026d4:	add	w3, w0, w0, lsl #2
  4026d8:	lsl	w3, w3, #2
  4026dc:	add	w3, w3, #0x1
  4026e0:	and	w3, w3, #0xfff00fff
  4026e4:	eor	w3, w3, w2
  4026e8:	sdiv	w0, w3, w1
  4026ec:	msub	w0, w0, w1, w3
  4026f0:	add	w0, w0, #0x6
  4026f4:	add	w3, w0, w0, lsl #2
  4026f8:	lsl	w3, w3, #2
  4026fc:	add	w3, w3, #0x1
  402700:	and	w3, w3, #0xfff00fff
  402704:	eor	w3, w3, w2
  402708:	sdiv	w0, w3, w1
  40270c:	msub	w0, w0, w1, w3
  402710:	add	w0, w0, #0x6
  402714:	add	w3, w0, w0, lsl #2
  402718:	lsl	w3, w3, #2
  40271c:	add	w3, w3, #0x1
  402720:	and	w3, w3, #0xfff00fff
  402724:	eor	w3, w3, w2
  402728:	sdiv	w0, w3, w1
  40272c:	msub	w0, w0, w1, w3
  402730:	add	w0, w0, #0x6
  402734:	add	w3, w0, w0, lsl #2
  402738:	lsl	w3, w3, #2
  40273c:	add	w3, w3, #0x1
  402740:	and	w3, w3, #0xfff00fff
  402744:	eor	w3, w3, w2
  402748:	sdiv	w0, w3, w1
  40274c:	msub	w0, w0, w1, w3
  402750:	add	w0, w0, #0x6
  402754:	add	w3, w0, w0, lsl #2
  402758:	lsl	w3, w3, #2
  40275c:	add	w3, w3, #0x1
  402760:	and	w3, w3, #0xfff00fff
  402764:	eor	w3, w3, w2
  402768:	sdiv	w0, w3, w1
  40276c:	msub	w0, w0, w1, w3
  402770:	add	w0, w0, #0x6
  402774:	add	w3, w0, w0, lsl #2
  402778:	lsl	w3, w3, #2
  40277c:	add	w3, w3, #0x1
  402780:	and	w3, w3, #0xfff00fff
  402784:	eor	w3, w3, w2
  402788:	sdiv	w0, w3, w1
  40278c:	msub	w0, w0, w1, w3
  402790:	add	w0, w0, #0x6
  402794:	add	w3, w0, w0, lsl #2
  402798:	lsl	w3, w3, #2
  40279c:	add	w3, w3, #0x1
  4027a0:	and	w3, w3, #0xfff00fff
  4027a4:	eor	w3, w3, w2
  4027a8:	sdiv	w0, w3, w1
  4027ac:	msub	w0, w0, w1, w3
  4027b0:	add	w0, w0, #0x6
  4027b4:	add	w3, w0, w0, lsl #2
  4027b8:	lsl	w3, w3, #2
  4027bc:	add	w3, w3, #0x1
  4027c0:	and	w3, w3, #0xfff00fff
  4027c4:	eor	w3, w3, w2
  4027c8:	sdiv	w0, w3, w1
  4027cc:	msub	w0, w0, w1, w3
  4027d0:	add	w0, w0, #0x6
  4027d4:	add	w3, w0, w0, lsl #2
  4027d8:	lsl	w3, w3, #2
  4027dc:	add	w3, w3, #0x1
  4027e0:	and	w3, w3, #0xfff00fff
  4027e4:	eor	w3, w3, w2
  4027e8:	sdiv	w0, w3, w1
  4027ec:	msub	w0, w0, w1, w3
  4027f0:	add	w0, w0, #0x6
  4027f4:	add	w3, w0, w0, lsl #2
  4027f8:	lsl	w3, w3, #2
  4027fc:	add	w3, w3, #0x1
  402800:	and	w3, w3, #0xfff00fff
  402804:	eor	w3, w3, w2
  402808:	sdiv	w0, w3, w1
  40280c:	msub	w0, w0, w1, w3
  402810:	add	w0, w0, #0x6
  402814:	add	w3, w0, w0, lsl #2
  402818:	lsl	w3, w3, #2
  40281c:	add	w3, w3, #0x1
  402820:	and	w3, w3, #0xfff00fff
  402824:	eor	w3, w3, w2
  402828:	sdiv	w0, w3, w1
  40282c:	msub	w0, w0, w1, w3
  402830:	add	w0, w0, #0x6
  402834:	add	w3, w0, w0, lsl #2
  402838:	lsl	w3, w3, #2
  40283c:	add	w3, w3, #0x1
  402840:	and	w3, w3, #0xfff00fff
  402844:	eor	w3, w3, w2
  402848:	sdiv	w0, w3, w1
  40284c:	msub	w0, w0, w1, w3
  402850:	add	w0, w0, #0x6
  402854:	add	w3, w0, w0, lsl #2
  402858:	lsl	w3, w3, #2
  40285c:	add	w3, w3, #0x1
  402860:	and	w3, w3, #0xfff00fff
  402864:	eor	w3, w3, w2
  402868:	sdiv	w0, w3, w1
  40286c:	msub	w0, w0, w1, w3
  402870:	add	w0, w0, #0x6
  402874:	add	w3, w0, w0, lsl #2
  402878:	lsl	w3, w3, #2
  40287c:	add	w3, w3, #0x1
  402880:	and	w3, w3, #0xfff00fff
  402884:	eor	w3, w3, w2
  402888:	sdiv	w0, w3, w1
  40288c:	msub	w0, w0, w1, w3
  402890:	add	w0, w0, #0x6
  402894:	add	w3, w0, w0, lsl #2
  402898:	lsl	w3, w3, #2
  40289c:	add	w3, w3, #0x1
  4028a0:	and	w3, w3, #0xfff00fff
  4028a4:	eor	w3, w3, w2
  4028a8:	sdiv	w0, w3, w1
  4028ac:	msub	w0, w0, w1, w3
  4028b0:	add	w0, w0, #0x6
  4028b4:	add	w3, w0, w0, lsl #2
  4028b8:	lsl	w3, w3, #2
  4028bc:	add	w3, w3, #0x1
  4028c0:	and	w3, w3, #0xfff00fff
  4028c4:	eor	w3, w3, w2
  4028c8:	sdiv	w0, w3, w1
  4028cc:	msub	w0, w0, w1, w3
  4028d0:	add	w0, w0, #0x6
  4028d4:	add	w3, w0, w0, lsl #2
  4028d8:	lsl	w3, w3, #2
  4028dc:	add	w3, w3, #0x1
  4028e0:	and	w3, w3, #0xfff00fff
  4028e4:	eor	w3, w3, w2
  4028e8:	sdiv	w0, w3, w1
  4028ec:	msub	w0, w0, w1, w3
  4028f0:	add	w0, w0, #0x6
  4028f4:	add	w3, w0, w0, lsl #2
  4028f8:	lsl	w3, w3, #2
  4028fc:	add	w3, w3, #0x1
  402900:	and	w3, w3, #0xfff00fff
  402904:	eor	w3, w3, w2
  402908:	sdiv	w0, w3, w1
  40290c:	msub	w0, w0, w1, w3
  402910:	add	w0, w0, #0x6
  402914:	add	w3, w0, w0, lsl #2
  402918:	lsl	w3, w3, #2
  40291c:	add	w3, w3, #0x1
  402920:	and	w3, w3, #0xfff00fff
  402924:	eor	w3, w3, w2
  402928:	sdiv	w0, w3, w1
  40292c:	msub	w0, w0, w1, w3
  402930:	add	w0, w0, #0x6
  402934:	add	w3, w0, w0, lsl #2
  402938:	lsl	w3, w3, #2
  40293c:	add	w3, w3, #0x1
  402940:	and	w3, w3, #0xfff00fff
  402944:	eor	w3, w3, w2
  402948:	sdiv	w0, w3, w1
  40294c:	msub	w0, w0, w1, w3
  402950:	add	w0, w0, #0x6
  402954:	add	w3, w0, w0, lsl #2
  402958:	lsl	w3, w3, #2
  40295c:	add	w3, w3, #0x1
  402960:	and	w3, w3, #0xfff00fff
  402964:	eor	w3, w3, w2
  402968:	sdiv	w0, w3, w1
  40296c:	msub	w0, w0, w1, w3
  402970:	add	w0, w0, #0x6
  402974:	add	w3, w0, w0, lsl #2
  402978:	lsl	w3, w3, #2
  40297c:	add	w3, w3, #0x1
  402980:	and	w3, w3, #0xfff00fff
  402984:	eor	w3, w3, w2
  402988:	sdiv	w0, w3, w1
  40298c:	msub	w0, w0, w1, w3
  402990:	add	w0, w0, #0x6
  402994:	add	w3, w0, w0, lsl #2
  402998:	lsl	w3, w3, #2
  40299c:	add	w3, w3, #0x1
  4029a0:	and	w3, w3, #0xfff00fff
  4029a4:	eor	w3, w3, w2
  4029a8:	sdiv	w0, w3, w1
  4029ac:	msub	w0, w0, w1, w3
  4029b0:	add	w0, w0, #0x6
  4029b4:	add	w3, w0, w0, lsl #2
  4029b8:	lsl	w3, w3, #2
  4029bc:	add	w3, w3, #0x1
  4029c0:	and	w3, w3, #0xfff00fff
  4029c4:	eor	w3, w3, w2
  4029c8:	sdiv	w0, w3, w1
  4029cc:	msub	w0, w0, w1, w3
  4029d0:	add	w0, w0, #0x6
  4029d4:	add	w3, w0, w0, lsl #2
  4029d8:	lsl	w3, w3, #2
  4029dc:	add	w3, w3, #0x1
  4029e0:	and	w3, w3, #0xfff00fff
  4029e4:	eor	w3, w3, w2
  4029e8:	sdiv	w0, w3, w1
  4029ec:	msub	w0, w0, w1, w3
  4029f0:	add	w0, w0, #0x6
  4029f4:	add	w3, w0, w0, lsl #2
  4029f8:	lsl	w3, w3, #2
  4029fc:	add	w3, w3, #0x1
  402a00:	and	w3, w3, #0xfff00fff
  402a04:	eor	w3, w3, w2
  402a08:	sdiv	w0, w3, w1
  402a0c:	msub	w0, w0, w1, w3
  402a10:	add	w0, w0, #0x6
  402a14:	add	w3, w0, w0, lsl #2
  402a18:	lsl	w3, w3, #2
  402a1c:	add	w3, w3, #0x1
  402a20:	and	w3, w3, #0xfff00fff
  402a24:	eor	w3, w3, w2
  402a28:	sdiv	w0, w3, w1
  402a2c:	msub	w0, w0, w1, w3
  402a30:	add	w0, w0, #0x6
  402a34:	add	w3, w0, w0, lsl #2
  402a38:	lsl	w3, w3, #2
  402a3c:	add	w3, w3, #0x1
  402a40:	and	w3, w3, #0xfff00fff
  402a44:	eor	w3, w3, w2
  402a48:	sdiv	w0, w3, w1
  402a4c:	msub	w0, w0, w1, w3
  402a50:	add	w0, w0, #0x6
  402a54:	add	w3, w0, w0, lsl #2
  402a58:	lsl	w3, w3, #2
  402a5c:	add	w3, w3, #0x1
  402a60:	and	w3, w3, #0xfff00fff
  402a64:	eor	w3, w3, w2
  402a68:	sdiv	w0, w3, w1
  402a6c:	msub	w0, w0, w1, w3
  402a70:	add	w0, w0, #0x6
  402a74:	add	w3, w0, w0, lsl #2
  402a78:	lsl	w3, w3, #2
  402a7c:	add	w3, w3, #0x1
  402a80:	and	w3, w3, #0xfff00fff
  402a84:	eor	w3, w3, w2
  402a88:	sdiv	w0, w3, w1
  402a8c:	msub	w0, w0, w1, w3
  402a90:	add	w0, w0, #0x6
  402a94:	add	w3, w0, w0, lsl #2
  402a98:	lsl	w3, w3, #2
  402a9c:	add	w3, w3, #0x1
  402aa0:	and	w3, w3, #0xfff00fff
  402aa4:	eor	w3, w3, w2
  402aa8:	sdiv	w0, w3, w1
  402aac:	msub	w0, w0, w1, w3
  402ab0:	add	w0, w0, #0x6
  402ab4:	add	w3, w0, w0, lsl #2
  402ab8:	lsl	w3, w3, #2
  402abc:	add	w3, w3, #0x1
  402ac0:	and	w3, w3, #0xfff00fff
  402ac4:	eor	w3, w3, w2
  402ac8:	sdiv	w0, w3, w1
  402acc:	msub	w0, w0, w1, w3
  402ad0:	add	w0, w0, #0x6
  402ad4:	add	w3, w0, w0, lsl #2
  402ad8:	lsl	w3, w3, #2
  402adc:	add	w3, w3, #0x1
  402ae0:	and	w3, w3, #0xfff00fff
  402ae4:	eor	w3, w3, w2
  402ae8:	sdiv	w0, w3, w1
  402aec:	msub	w0, w0, w1, w3
  402af0:	add	w0, w0, #0x6
  402af4:	add	w3, w0, w0, lsl #2
  402af8:	lsl	w3, w3, #2
  402afc:	add	w3, w3, #0x1
  402b00:	and	w3, w3, #0xfff00fff
  402b04:	eor	w3, w3, w2
  402b08:	sdiv	w0, w3, w1
  402b0c:	msub	w0, w0, w1, w3
  402b10:	add	w0, w0, #0x6
  402b14:	add	w3, w0, w0, lsl #2
  402b18:	lsl	w3, w3, #2
  402b1c:	add	w3, w3, #0x1
  402b20:	and	w3, w3, #0xfff00fff
  402b24:	eor	w3, w3, w2
  402b28:	sdiv	w0, w3, w1
  402b2c:	msub	w0, w0, w1, w3
  402b30:	add	w0, w0, #0x6
  402b34:	add	w3, w0, w0, lsl #2
  402b38:	lsl	w3, w3, #2
  402b3c:	add	w3, w3, #0x1
  402b40:	and	w3, w3, #0xfff00fff
  402b44:	eor	w3, w3, w2
  402b48:	sdiv	w0, w3, w1
  402b4c:	msub	w0, w0, w1, w3
  402b50:	add	w0, w0, #0x6
  402b54:	add	w3, w0, w0, lsl #2
  402b58:	lsl	w3, w3, #2
  402b5c:	add	w3, w3, #0x1
  402b60:	and	w3, w3, #0xfff00fff
  402b64:	eor	w3, w3, w2
  402b68:	sdiv	w0, w3, w1
  402b6c:	msub	w0, w0, w1, w3
  402b70:	add	w0, w0, #0x6
  402b74:	add	w3, w0, w0, lsl #2
  402b78:	lsl	w3, w3, #2
  402b7c:	add	w3, w3, #0x1
  402b80:	and	w3, w3, #0xfff00fff
  402b84:	eor	w3, w3, w2
  402b88:	sdiv	w0, w3, w1
  402b8c:	msub	w0, w0, w1, w3
  402b90:	add	w0, w0, #0x6
  402b94:	add	w3, w0, w0, lsl #2
  402b98:	lsl	w3, w3, #2
  402b9c:	add	w3, w3, #0x1
  402ba0:	and	w3, w3, #0xfff00fff
  402ba4:	eor	w3, w3, w2
  402ba8:	sdiv	w0, w3, w1
  402bac:	msub	w0, w0, w1, w3
  402bb0:	add	w0, w0, #0x6
  402bb4:	add	w3, w0, w0, lsl #2
  402bb8:	lsl	w3, w3, #2
  402bbc:	add	w3, w3, #0x1
  402bc0:	and	w3, w3, #0xfff00fff
  402bc4:	eor	w3, w3, w2
  402bc8:	sdiv	w0, w3, w1
  402bcc:	msub	w0, w0, w1, w3
  402bd0:	add	w0, w0, #0x6
  402bd4:	add	w3, w0, w0, lsl #2
  402bd8:	lsl	w3, w3, #2
  402bdc:	add	w3, w3, #0x1
  402be0:	and	w3, w3, #0xfff00fff
  402be4:	eor	w3, w3, w2
  402be8:	sdiv	w0, w3, w1
  402bec:	msub	w0, w0, w1, w3
  402bf0:	add	w0, w0, #0x6
  402bf4:	add	w3, w0, w0, lsl #2
  402bf8:	lsl	w3, w3, #2
  402bfc:	add	w3, w3, #0x1
  402c00:	and	w3, w3, #0xfff00fff
  402c04:	eor	w3, w3, w2
  402c08:	sdiv	w0, w3, w1
  402c0c:	msub	w0, w0, w1, w3
  402c10:	add	w0, w0, #0x6
  402c14:	add	w3, w0, w0, lsl #2
  402c18:	lsl	w3, w3, #2
  402c1c:	add	w3, w3, #0x1
  402c20:	and	w3, w3, #0xfff00fff
  402c24:	eor	w3, w3, w2
  402c28:	sdiv	w0, w3, w1
  402c2c:	msub	w0, w0, w1, w3
  402c30:	add	w0, w0, #0x6
  402c34:	add	w3, w0, w0, lsl #2
  402c38:	lsl	w3, w3, #2
  402c3c:	add	w3, w3, #0x1
  402c40:	and	w3, w3, #0xfff00fff
  402c44:	eor	w3, w3, w2
  402c48:	sdiv	w0, w3, w1
  402c4c:	msub	w0, w0, w1, w3
  402c50:	add	w0, w0, #0x6
  402c54:	add	w3, w0, w0, lsl #2
  402c58:	lsl	w3, w3, #2
  402c5c:	add	w3, w3, #0x1
  402c60:	and	w3, w3, #0xfff00fff
  402c64:	eor	w3, w3, w2
  402c68:	sdiv	w0, w3, w1
  402c6c:	msub	w0, w0, w1, w3
  402c70:	add	w0, w0, #0x6
  402c74:	add	w3, w0, w0, lsl #2
  402c78:	lsl	w3, w3, #2
  402c7c:	add	w3, w3, #0x1
  402c80:	and	w3, w3, #0xfff00fff
  402c84:	eor	w3, w3, w2
  402c88:	sdiv	w0, w3, w1
  402c8c:	msub	w0, w0, w1, w3
  402c90:	add	w0, w0, #0x6
  402c94:	add	w3, w0, w0, lsl #2
  402c98:	lsl	w3, w3, #2
  402c9c:	add	w3, w3, #0x1
  402ca0:	and	w3, w3, #0xfff00fff
  402ca4:	eor	w3, w3, w2
  402ca8:	sdiv	w0, w3, w1
  402cac:	msub	w0, w0, w1, w3
  402cb0:	add	w0, w0, #0x6
  402cb4:	add	w3, w0, w0, lsl #2
  402cb8:	lsl	w3, w3, #2
  402cbc:	add	w3, w3, #0x1
  402cc0:	and	w3, w3, #0xfff00fff
  402cc4:	eor	w3, w3, w2
  402cc8:	sdiv	w0, w3, w1
  402ccc:	msub	w0, w0, w1, w3
  402cd0:	add	w0, w0, #0x6
  402cd4:	add	w3, w0, w0, lsl #2
  402cd8:	lsl	w3, w3, #2
  402cdc:	add	w3, w3, #0x1
  402ce0:	and	w3, w3, #0xfff00fff
  402ce4:	eor	w3, w3, w2
  402ce8:	sdiv	w0, w3, w1
  402cec:	msub	w0, w0, w1, w3
  402cf0:	add	w0, w0, #0x6
  402cf4:	add	w3, w0, w0, lsl #2
  402cf8:	lsl	w3, w3, #2
  402cfc:	add	w3, w3, #0x1
  402d00:	and	w3, w3, #0xfff00fff
  402d04:	eor	w3, w3, w2
  402d08:	sdiv	w0, w3, w1
  402d0c:	msub	w0, w0, w1, w3
  402d10:	add	w0, w0, #0x6
  402d14:	add	w3, w0, w0, lsl #2
  402d18:	lsl	w3, w3, #2
  402d1c:	add	w3, w3, #0x1
  402d20:	and	w3, w3, #0xfff00fff
  402d24:	eor	w3, w3, w2
  402d28:	sdiv	w0, w3, w1
  402d2c:	msub	w0, w0, w1, w3
  402d30:	add	w0, w0, #0x6
  402d34:	add	w3, w0, w0, lsl #2
  402d38:	lsl	w3, w3, #2
  402d3c:	add	w3, w3, #0x1
  402d40:	and	w3, w3, #0xfff00fff
  402d44:	eor	w3, w3, w2
  402d48:	sdiv	w0, w3, w1
  402d4c:	msub	w0, w0, w1, w3
  402d50:	add	w0, w0, #0x6
  402d54:	add	w3, w0, w0, lsl #2
  402d58:	lsl	w3, w3, #2
  402d5c:	add	w3, w3, #0x1
  402d60:	and	w3, w3, #0xfff00fff
  402d64:	eor	w3, w3, w2
  402d68:	sdiv	w0, w3, w1
  402d6c:	msub	w0, w0, w1, w3
  402d70:	add	w0, w0, #0x6
  402d74:	add	w3, w0, w0, lsl #2
  402d78:	lsl	w3, w3, #2
  402d7c:	add	w3, w3, #0x1
  402d80:	and	w3, w3, #0xfff00fff
  402d84:	eor	w3, w3, w2
  402d88:	sdiv	w0, w3, w1
  402d8c:	msub	w0, w0, w1, w3
  402d90:	add	w0, w0, #0x6
  402d94:	add	w3, w0, w0, lsl #2
  402d98:	lsl	w3, w3, #2
  402d9c:	add	w3, w3, #0x1
  402da0:	and	w3, w3, #0xfff00fff
  402da4:	eor	w3, w3, w2
  402da8:	sdiv	w0, w3, w1
  402dac:	msub	w0, w0, w1, w3
  402db0:	add	w0, w0, #0x6
  402db4:	add	w3, w0, w0, lsl #2
  402db8:	lsl	w3, w3, #2
  402dbc:	add	w3, w3, #0x1
  402dc0:	and	w3, w3, #0xfff00fff
  402dc4:	eor	w3, w3, w2
  402dc8:	sdiv	w0, w3, w1
  402dcc:	msub	w0, w0, w1, w3
  402dd0:	add	w0, w0, #0x6
  402dd4:	add	w3, w0, w0, lsl #2
  402dd8:	lsl	w3, w3, #2
  402ddc:	add	w3, w3, #0x1
  402de0:	and	w3, w3, #0xfff00fff
  402de4:	eor	w3, w3, w2
  402de8:	sdiv	w0, w3, w1
  402dec:	msub	w0, w0, w1, w3
  402df0:	add	w0, w0, #0x6
  402df4:	add	w3, w0, w0, lsl #2
  402df8:	lsl	w3, w3, #2
  402dfc:	add	w3, w3, #0x1
  402e00:	and	w3, w3, #0xfff00fff
  402e04:	eor	w3, w3, w2
  402e08:	sdiv	w0, w3, w1
  402e0c:	msub	w0, w0, w1, w3
  402e10:	add	w0, w0, #0x6
  402e14:	add	w3, w0, w0, lsl #2
  402e18:	lsl	w3, w3, #2
  402e1c:	add	w3, w3, #0x1
  402e20:	and	w3, w3, #0xfff00fff
  402e24:	eor	w3, w3, w2
  402e28:	sdiv	w0, w3, w1
  402e2c:	msub	w0, w0, w1, w3
  402e30:	add	w0, w0, #0x6
  402e34:	add	w3, w0, w0, lsl #2
  402e38:	lsl	w3, w3, #2
  402e3c:	add	w3, w3, #0x1
  402e40:	and	w3, w3, #0xfff00fff
  402e44:	eor	w3, w3, w2
  402e48:	sdiv	w0, w3, w1
  402e4c:	msub	w0, w0, w1, w3
  402e50:	add	w0, w0, #0x6
  402e54:	add	w3, w0, w0, lsl #2
  402e58:	lsl	w3, w3, #2
  402e5c:	add	w3, w3, #0x1
  402e60:	and	w3, w3, #0xfff00fff
  402e64:	eor	w3, w3, w2
  402e68:	sdiv	w0, w3, w1
  402e6c:	msub	w0, w0, w1, w3
  402e70:	add	w0, w0, #0x6
  402e74:	add	w3, w0, w0, lsl #2
  402e78:	lsl	w3, w3, #2
  402e7c:	add	w3, w3, #0x1
  402e80:	and	w3, w3, #0xfff00fff
  402e84:	eor	w3, w3, w2
  402e88:	sdiv	w0, w3, w1
  402e8c:	msub	w0, w0, w1, w3
  402e90:	add	w0, w0, #0x6
  402e94:	add	w3, w0, w0, lsl #2
  402e98:	lsl	w3, w3, #2
  402e9c:	add	w3, w3, #0x1
  402ea0:	and	w3, w3, #0xfff00fff
  402ea4:	eor	w3, w3, w2
  402ea8:	sdiv	w0, w3, w1
  402eac:	msub	w0, w0, w1, w3
  402eb0:	add	w0, w0, #0x6
  402eb4:	add	w3, w0, w0, lsl #2
  402eb8:	lsl	w3, w3, #2
  402ebc:	add	w3, w3, #0x1
  402ec0:	and	w3, w3, #0xfff00fff
  402ec4:	eor	w3, w3, w2
  402ec8:	sdiv	w0, w3, w1
  402ecc:	msub	w0, w0, w1, w3
  402ed0:	add	w0, w0, #0x6
  402ed4:	add	w3, w0, w0, lsl #2
  402ed8:	lsl	w3, w3, #2
  402edc:	add	w3, w3, #0x1
  402ee0:	and	w3, w3, #0xfff00fff
  402ee4:	eor	w3, w3, w2
  402ee8:	sdiv	w0, w3, w1
  402eec:	msub	w0, w0, w1, w3
  402ef0:	add	w0, w0, #0x6
  402ef4:	add	w3, w0, w0, lsl #2
  402ef8:	lsl	w3, w3, #2
  402efc:	add	w3, w3, #0x1
  402f00:	and	w3, w3, #0xfff00fff
  402f04:	eor	w3, w3, w2
  402f08:	sdiv	w0, w3, w1
  402f0c:	msub	w0, w0, w1, w3
  402f10:	add	w0, w0, #0x6
  402f14:	add	w3, w0, w0, lsl #2
  402f18:	lsl	w3, w3, #2
  402f1c:	add	w3, w3, #0x1
  402f20:	and	w3, w3, #0xfff00fff
  402f24:	eor	w3, w3, w2
  402f28:	sdiv	w0, w3, w1
  402f2c:	msub	w0, w0, w1, w3
  402f30:	add	w0, w0, #0x6
  402f34:	add	w3, w0, w0, lsl #2
  402f38:	lsl	w3, w3, #2
  402f3c:	add	w3, w3, #0x1
  402f40:	and	w3, w3, #0xfff00fff
  402f44:	eor	w3, w3, w2
  402f48:	sdiv	w0, w3, w1
  402f4c:	msub	w0, w0, w1, w3
  402f50:	add	w0, w0, #0x6
  402f54:	add	w3, w0, w0, lsl #2
  402f58:	lsl	w3, w3, #2
  402f5c:	add	w3, w3, #0x1
  402f60:	and	w3, w3, #0xfff00fff
  402f64:	eor	w3, w3, w2
  402f68:	sdiv	w0, w3, w1
  402f6c:	msub	w0, w0, w1, w3
  402f70:	add	w0, w0, #0x6
  402f74:	add	w3, w0, w0, lsl #2
  402f78:	lsl	w3, w3, #2
  402f7c:	add	w3, w3, #0x1
  402f80:	and	w3, w3, #0xfff00fff
  402f84:	eor	w3, w3, w2
  402f88:	sdiv	w0, w3, w1
  402f8c:	msub	w0, w0, w1, w3
  402f90:	add	w0, w0, #0x6
  402f94:	add	w3, w0, w0, lsl #2
  402f98:	lsl	w3, w3, #2
  402f9c:	add	w3, w3, #0x1
  402fa0:	and	w3, w3, #0xfff00fff
  402fa4:	eor	w3, w3, w2
  402fa8:	sdiv	w0, w3, w1
  402fac:	msub	w0, w0, w1, w3
  402fb0:	add	w0, w0, #0x6
  402fb4:	add	w3, w0, w0, lsl #2
  402fb8:	lsl	w3, w3, #2
  402fbc:	add	w3, w3, #0x1
  402fc0:	and	w3, w3, #0xfff00fff
  402fc4:	eor	w3, w3, w2
  402fc8:	sdiv	w0, w3, w1
  402fcc:	msub	w0, w0, w1, w3
  402fd0:	add	w0, w0, #0x6
  402fd4:	add	w3, w0, w0, lsl #2
  402fd8:	lsl	w3, w3, #2
  402fdc:	add	w3, w3, #0x1
  402fe0:	and	w3, w3, #0xfff00fff
  402fe4:	eor	w3, w3, w2
  402fe8:	sdiv	w0, w3, w1
  402fec:	msub	w0, w0, w1, w3
  402ff0:	add	w0, w0, #0x6
  402ff4:	add	w3, w0, w0, lsl #2
  402ff8:	lsl	w3, w3, #2
  402ffc:	add	w3, w3, #0x1
  403000:	and	w3, w3, #0xfff00fff
  403004:	eor	w3, w3, w2
  403008:	sdiv	w0, w3, w1
  40300c:	msub	w0, w0, w1, w3
  403010:	add	w0, w0, #0x6
  403014:	add	w3, w0, w0, lsl #2
  403018:	lsl	w3, w3, #2
  40301c:	add	w3, w3, #0x1
  403020:	and	w3, w3, #0xfff00fff
  403024:	eor	w3, w3, w2
  403028:	sdiv	w0, w3, w1
  40302c:	msub	w0, w0, w1, w3
  403030:	add	w0, w0, #0x6
  403034:	add	w3, w0, w0, lsl #2
  403038:	lsl	w3, w3, #2
  40303c:	add	w3, w3, #0x1
  403040:	and	w3, w3, #0xfff00fff
  403044:	eor	w3, w3, w2
  403048:	sdiv	w0, w3, w1
  40304c:	msub	w0, w0, w1, w3
  403050:	add	w0, w0, #0x6
  403054:	add	w3, w0, w0, lsl #2
  403058:	lsl	w3, w3, #2
  40305c:	add	w3, w3, #0x1
  403060:	and	w3, w3, #0xfff00fff
  403064:	eor	w3, w3, w2
  403068:	sdiv	w0, w3, w1
  40306c:	msub	w0, w0, w1, w3
  403070:	add	w0, w0, #0x6
  403074:	add	w3, w0, w0, lsl #2
  403078:	lsl	w3, w3, #2
  40307c:	add	w3, w3, #0x1
  403080:	and	w3, w3, #0xfff00fff
  403084:	eor	w3, w3, w2
  403088:	sdiv	w0, w3, w1
  40308c:	msub	w0, w0, w1, w3
  403090:	add	w0, w0, #0x6
  403094:	add	w3, w0, w0, lsl #2
  403098:	lsl	w3, w3, #2
  40309c:	add	w3, w3, #0x1
  4030a0:	and	w3, w3, #0xfff00fff
  4030a4:	eor	w3, w3, w2
  4030a8:	sdiv	w0, w3, w1
  4030ac:	msub	w0, w0, w1, w3
  4030b0:	add	w0, w0, #0x6
  4030b4:	add	w3, w0, w0, lsl #2
  4030b8:	lsl	w3, w3, #2
  4030bc:	add	w3, w3, #0x1
  4030c0:	and	w3, w3, #0xfff00fff
  4030c4:	eor	w3, w3, w2
  4030c8:	sdiv	w0, w3, w1
  4030cc:	msub	w0, w0, w1, w3
  4030d0:	add	w0, w0, #0x6
  4030d4:	add	w3, w0, w0, lsl #2
  4030d8:	lsl	w3, w3, #2
  4030dc:	add	w3, w3, #0x1
  4030e0:	and	w3, w3, #0xfff00fff
  4030e4:	eor	w3, w3, w2
  4030e8:	sdiv	w0, w3, w1
  4030ec:	msub	w0, w0, w1, w3
  4030f0:	add	w0, w0, #0x6
  4030f4:	add	w3, w0, w0, lsl #2
  4030f8:	lsl	w3, w3, #2
  4030fc:	add	w3, w3, #0x1
  403100:	and	w3, w3, #0xfff00fff
  403104:	eor	w3, w3, w2
  403108:	sdiv	w0, w3, w1
  40310c:	msub	w0, w0, w1, w3
  403110:	add	w0, w0, #0x6
  403114:	add	w3, w0, w0, lsl #2
  403118:	lsl	w3, w3, #2
  40311c:	add	w3, w3, #0x1
  403120:	and	w3, w3, #0xfff00fff
  403124:	eor	w3, w3, w2
  403128:	sdiv	w0, w3, w1
  40312c:	msub	w0, w0, w1, w3
  403130:	add	w0, w0, #0x6
  403134:	add	w3, w0, w0, lsl #2
  403138:	lsl	w3, w3, #2
  40313c:	add	w3, w3, #0x1
  403140:	and	w3, w3, #0xfff00fff
  403144:	eor	w3, w3, w2
  403148:	sdiv	w0, w3, w1
  40314c:	msub	w0, w0, w1, w3
  403150:	add	w0, w0, #0x6
  403154:	add	w3, w0, w0, lsl #2
  403158:	lsl	w3, w3, #2
  40315c:	add	w3, w3, #0x1
  403160:	and	w3, w3, #0xfff00fff
  403164:	eor	w3, w3, w2
  403168:	sdiv	w0, w3, w1
  40316c:	msub	w0, w0, w1, w3
  403170:	add	w0, w0, #0x6
  403174:	add	w3, w0, w0, lsl #2
  403178:	lsl	w3, w3, #2
  40317c:	add	w3, w3, #0x1
  403180:	and	w3, w3, #0xfff00fff
  403184:	eor	w3, w3, w2
  403188:	sdiv	w0, w3, w1
  40318c:	msub	w0, w0, w1, w3
  403190:	add	w0, w0, #0x6
  403194:	add	w3, w0, w0, lsl #2
  403198:	lsl	w3, w3, #2
  40319c:	add	w3, w3, #0x1
  4031a0:	and	w3, w3, #0xfff00fff
  4031a4:	eor	w3, w3, w2
  4031a8:	sdiv	w0, w3, w1
  4031ac:	msub	w0, w0, w1, w3
  4031b0:	add	w0, w0, #0x6
  4031b4:	add	w3, w0, w0, lsl #2
  4031b8:	lsl	w3, w3, #2
  4031bc:	add	w3, w3, #0x1
  4031c0:	and	w3, w3, #0xfff00fff
  4031c4:	eor	w3, w3, w2
  4031c8:	sdiv	w0, w3, w1
  4031cc:	msub	w0, w0, w1, w3
  4031d0:	add	w0, w0, #0x6
  4031d4:	add	w3, w0, w0, lsl #2
  4031d8:	lsl	w3, w3, #2
  4031dc:	add	w3, w3, #0x1
  4031e0:	and	w3, w3, #0xfff00fff
  4031e4:	eor	w3, w3, w2
  4031e8:	sdiv	w0, w3, w1
  4031ec:	msub	w0, w0, w1, w3
  4031f0:	add	w0, w0, #0x6
  4031f4:	add	w3, w0, w0, lsl #2
  4031f8:	lsl	w3, w3, #2
  4031fc:	add	w3, w3, #0x1
  403200:	and	w3, w3, #0xfff00fff
  403204:	eor	w3, w3, w2
  403208:	sdiv	w0, w3, w1
  40320c:	msub	w0, w0, w1, w3
  403210:	add	w0, w0, #0x6
  403214:	add	w3, w0, w0, lsl #2
  403218:	lsl	w3, w3, #2
  40321c:	add	w3, w3, #0x1
  403220:	and	w3, w3, #0xfff00fff
  403224:	eor	w3, w3, w2
  403228:	sdiv	w0, w3, w1
  40322c:	msub	w0, w0, w1, w3
  403230:	add	w0, w0, #0x6
  403234:	add	w3, w0, w0, lsl #2
  403238:	lsl	w3, w3, #2
  40323c:	add	w3, w3, #0x1
  403240:	and	w3, w3, #0xfff00fff
  403244:	eor	w3, w3, w2
  403248:	sdiv	w0, w3, w1
  40324c:	msub	w0, w0, w1, w3
  403250:	add	w0, w0, #0x6
  403254:	add	w3, w0, w0, lsl #2
  403258:	lsl	w3, w3, #2
  40325c:	add	w3, w3, #0x1
  403260:	and	w3, w3, #0xfff00fff
  403264:	eor	w3, w3, w2
  403268:	sdiv	w0, w3, w1
  40326c:	msub	w0, w0, w1, w3
  403270:	add	w0, w0, #0x6
  403274:	add	w3, w0, w0, lsl #2
  403278:	lsl	w3, w3, #2
  40327c:	add	w3, w3, #0x1
  403280:	and	w3, w3, #0xfff00fff
  403284:	eor	w3, w3, w2
  403288:	sdiv	w0, w3, w1
  40328c:	msub	w0, w0, w1, w3
  403290:	add	w0, w0, #0x6
  403294:	add	w3, w0, w0, lsl #2
  403298:	lsl	w3, w3, #2
  40329c:	add	w3, w3, #0x1
  4032a0:	and	w3, w3, #0xfff00fff
  4032a4:	eor	w3, w3, w2
  4032a8:	sdiv	w0, w3, w1
  4032ac:	msub	w0, w0, w1, w3
  4032b0:	add	w0, w0, #0x6
  4032b4:	add	w3, w0, w0, lsl #2
  4032b8:	lsl	w3, w3, #2
  4032bc:	add	w3, w3, #0x1
  4032c0:	and	w3, w3, #0xfff00fff
  4032c4:	eor	w3, w3, w2
  4032c8:	sdiv	w0, w3, w1
  4032cc:	msub	w0, w0, w1, w3
  4032d0:	add	w0, w0, #0x6
  4032d4:	add	w3, w0, w0, lsl #2
  4032d8:	lsl	w3, w3, #2
  4032dc:	add	w3, w3, #0x1
  4032e0:	and	w3, w3, #0xfff00fff
  4032e4:	eor	w3, w3, w2
  4032e8:	sdiv	w0, w3, w1
  4032ec:	msub	w0, w0, w1, w3
  4032f0:	add	w0, w0, #0x6
  4032f4:	add	w3, w0, w0, lsl #2
  4032f8:	lsl	w3, w3, #2
  4032fc:	add	w3, w3, #0x1
  403300:	and	w3, w3, #0xfff00fff
  403304:	eor	w3, w3, w2
  403308:	sdiv	w0, w3, w1
  40330c:	msub	w0, w0, w1, w3
  403310:	add	w0, w0, #0x6
  403314:	add	w3, w0, w0, lsl #2
  403318:	lsl	w3, w3, #2
  40331c:	add	w3, w3, #0x1
  403320:	and	w3, w3, #0xfff00fff
  403324:	eor	w3, w3, w2
  403328:	sdiv	w0, w3, w1
  40332c:	msub	w0, w0, w1, w3
  403330:	add	w0, w0, #0x6
  403334:	add	w3, w0, w0, lsl #2
  403338:	lsl	w3, w3, #2
  40333c:	add	w3, w3, #0x1
  403340:	and	w3, w3, #0xfff00fff
  403344:	eor	w3, w3, w2
  403348:	sdiv	w0, w3, w1
  40334c:	msub	w0, w0, w1, w3
  403350:	add	w0, w0, #0x6
  403354:	add	w3, w0, w0, lsl #2
  403358:	lsl	w3, w3, #2
  40335c:	add	w3, w3, #0x1
  403360:	and	w3, w3, #0xfff00fff
  403364:	eor	w3, w3, w2
  403368:	sdiv	w0, w3, w1
  40336c:	msub	w0, w0, w1, w3
  403370:	add	w0, w0, #0x6
  403374:	add	w3, w0, w0, lsl #2
  403378:	lsl	w3, w3, #2
  40337c:	add	w3, w3, #0x1
  403380:	and	w3, w3, #0xfff00fff
  403384:	eor	w3, w3, w2
  403388:	sdiv	w0, w3, w1
  40338c:	msub	w0, w0, w1, w3
  403390:	add	w0, w0, #0x6
  403394:	add	w3, w0, w0, lsl #2
  403398:	lsl	w3, w3, #2
  40339c:	add	w3, w3, #0x1
  4033a0:	and	w3, w3, #0xfff00fff
  4033a4:	eor	w3, w3, w2
  4033a8:	sdiv	w0, w3, w1
  4033ac:	msub	w0, w0, w1, w3
  4033b0:	add	w0, w0, #0x6
  4033b4:	add	w3, w0, w0, lsl #2
  4033b8:	lsl	w3, w3, #2
  4033bc:	add	w3, w3, #0x1
  4033c0:	and	w3, w3, #0xfff00fff
  4033c4:	eor	w3, w3, w2
  4033c8:	sdiv	w0, w3, w1
  4033cc:	msub	w0, w0, w1, w3
  4033d0:	add	w0, w0, #0x6
  4033d4:	add	w3, w0, w0, lsl #2
  4033d8:	lsl	w3, w3, #2
  4033dc:	add	w3, w3, #0x1
  4033e0:	and	w3, w3, #0xfff00fff
  4033e4:	eor	w3, w3, w2
  4033e8:	sdiv	w0, w3, w1
  4033ec:	msub	w0, w0, w1, w3
  4033f0:	add	w0, w0, #0x6
  4033f4:	add	w3, w0, w0, lsl #2
  4033f8:	lsl	w3, w3, #2
  4033fc:	add	w3, w3, #0x1
  403400:	and	w3, w3, #0xfff00fff
  403404:	eor	w3, w3, w2
  403408:	sdiv	w0, w3, w1
  40340c:	msub	w0, w0, w1, w3
  403410:	add	w0, w0, #0x6
  403414:	add	w3, w0, w0, lsl #2
  403418:	lsl	w3, w3, #2
  40341c:	add	w3, w3, #0x1
  403420:	and	w3, w3, #0xfff00fff
  403424:	eor	w3, w3, w2
  403428:	sdiv	w0, w3, w1
  40342c:	msub	w0, w0, w1, w3
  403430:	add	w0, w0, #0x6
  403434:	add	w3, w0, w0, lsl #2
  403438:	lsl	w3, w3, #2
  40343c:	add	w3, w3, #0x1
  403440:	and	w3, w3, #0xfff00fff
  403444:	eor	w3, w3, w2
  403448:	sdiv	w0, w3, w1
  40344c:	msub	w0, w0, w1, w3
  403450:	add	w0, w0, #0x6
  403454:	add	w3, w0, w0, lsl #2
  403458:	lsl	w3, w3, #2
  40345c:	add	w3, w3, #0x1
  403460:	and	w3, w3, #0xfff00fff
  403464:	eor	w3, w3, w2
  403468:	sdiv	w0, w3, w1
  40346c:	msub	w0, w0, w1, w3
  403470:	add	w0, w0, #0x6
  403474:	add	w3, w0, w0, lsl #2
  403478:	lsl	w3, w3, #2
  40347c:	add	w3, w3, #0x1
  403480:	and	w3, w3, #0xfff00fff
  403484:	eor	w3, w3, w2
  403488:	sdiv	w0, w3, w1
  40348c:	msub	w0, w0, w1, w3
  403490:	add	w0, w0, #0x6
  403494:	add	w3, w0, w0, lsl #2
  403498:	lsl	w3, w3, #2
  40349c:	add	w3, w3, #0x1
  4034a0:	and	w3, w3, #0xfff00fff
  4034a4:	eor	w3, w3, w2
  4034a8:	sdiv	w0, w3, w1
  4034ac:	msub	w0, w0, w1, w3
  4034b0:	add	w0, w0, #0x6
  4034b4:	add	w3, w0, w0, lsl #2
  4034b8:	lsl	w3, w3, #2
  4034bc:	add	w3, w3, #0x1
  4034c0:	and	w3, w3, #0xfff00fff
  4034c4:	eor	w3, w3, w2
  4034c8:	sdiv	w0, w3, w1
  4034cc:	msub	w0, w0, w1, w3
  4034d0:	add	w0, w0, #0x6
  4034d4:	add	w3, w0, w0, lsl #2
  4034d8:	lsl	w3, w3, #2
  4034dc:	add	w3, w3, #0x1
  4034e0:	and	w3, w3, #0xfff00fff
  4034e4:	eor	w3, w3, w2
  4034e8:	sdiv	w0, w3, w1
  4034ec:	msub	w0, w0, w1, w3
  4034f0:	add	w0, w0, #0x6
  4034f4:	add	w3, w0, w0, lsl #2
  4034f8:	lsl	w3, w3, #2
  4034fc:	add	w3, w3, #0x1
  403500:	and	w3, w3, #0xfff00fff
  403504:	eor	w3, w3, w2
  403508:	sdiv	w0, w3, w1
  40350c:	msub	w0, w0, w1, w3
  403510:	add	w0, w0, #0x6
  403514:	add	w3, w0, w0, lsl #2
  403518:	lsl	w3, w3, #2
  40351c:	add	w3, w3, #0x1
  403520:	and	w3, w3, #0xfff00fff
  403524:	eor	w3, w3, w2
  403528:	sdiv	w0, w3, w1
  40352c:	msub	w0, w0, w1, w3
  403530:	add	w0, w0, #0x6
  403534:	add	w3, w0, w0, lsl #2
  403538:	lsl	w3, w3, #2
  40353c:	add	w3, w3, #0x1
  403540:	and	w3, w3, #0xfff00fff
  403544:	eor	w3, w3, w2
  403548:	sdiv	w0, w3, w1
  40354c:	msub	w0, w0, w1, w3
  403550:	add	w0, w0, #0x6
  403554:	add	w3, w0, w0, lsl #2
  403558:	lsl	w3, w3, #2
  40355c:	add	w3, w3, #0x1
  403560:	and	w3, w3, #0xfff00fff
  403564:	eor	w3, w3, w2
  403568:	sdiv	w0, w3, w1
  40356c:	msub	w0, w0, w1, w3
  403570:	add	w0, w0, #0x6
  403574:	add	w3, w0, w0, lsl #2
  403578:	lsl	w3, w3, #2
  40357c:	add	w3, w3, #0x1
  403580:	and	w3, w3, #0xfff00fff
  403584:	eor	w3, w3, w2
  403588:	sdiv	w0, w3, w1
  40358c:	msub	w0, w0, w1, w3
  403590:	add	w0, w0, #0x6
  403594:	add	w3, w0, w0, lsl #2
  403598:	lsl	w3, w3, #2
  40359c:	add	w3, w3, #0x1
  4035a0:	and	w3, w3, #0xfff00fff
  4035a4:	eor	w3, w3, w2
  4035a8:	sdiv	w0, w3, w1
  4035ac:	msub	w0, w0, w1, w3
  4035b0:	add	w0, w0, #0x6
  4035b4:	add	w3, w0, w0, lsl #2
  4035b8:	lsl	w3, w3, #2
  4035bc:	add	w3, w3, #0x1
  4035c0:	and	w3, w3, #0xfff00fff
  4035c4:	eor	w3, w3, w2
  4035c8:	sdiv	w0, w3, w1
  4035cc:	msub	w0, w0, w1, w3
  4035d0:	add	w0, w0, #0x6
  4035d4:	add	w3, w0, w0, lsl #2
  4035d8:	lsl	w3, w3, #2
  4035dc:	add	w3, w3, #0x1
  4035e0:	and	w3, w3, #0xfff00fff
  4035e4:	eor	w3, w3, w2
  4035e8:	sdiv	w0, w3, w1
  4035ec:	msub	w0, w0, w1, w3
  4035f0:	add	w0, w0, #0x6
  4035f4:	add	w3, w0, w0, lsl #2
  4035f8:	lsl	w3, w3, #2
  4035fc:	add	w3, w3, #0x1
  403600:	and	w3, w3, #0xfff00fff
  403604:	eor	w3, w3, w2
  403608:	sdiv	w0, w3, w1
  40360c:	msub	w0, w0, w1, w3
  403610:	add	w0, w0, #0x6
  403614:	add	w3, w0, w0, lsl #2
  403618:	lsl	w3, w3, #2
  40361c:	add	w3, w3, #0x1
  403620:	and	w3, w3, #0xfff00fff
  403624:	eor	w3, w3, w2
  403628:	sdiv	w0, w3, w1
  40362c:	msub	w0, w0, w1, w3
  403630:	add	w0, w0, #0x6
  403634:	add	w3, w0, w0, lsl #2
  403638:	lsl	w3, w3, #2
  40363c:	add	w3, w3, #0x1
  403640:	and	w3, w3, #0xfff00fff
  403644:	eor	w3, w3, w2
  403648:	sdiv	w0, w3, w1
  40364c:	msub	w0, w0, w1, w3
  403650:	add	w0, w0, #0x6
  403654:	add	w3, w0, w0, lsl #2
  403658:	lsl	w3, w3, #2
  40365c:	add	w3, w3, #0x1
  403660:	and	w3, w3, #0xfff00fff
  403664:	eor	w3, w3, w2
  403668:	sdiv	w0, w3, w1
  40366c:	msub	w0, w0, w1, w3
  403670:	add	w0, w0, #0x6
  403674:	add	w3, w0, w0, lsl #2
  403678:	lsl	w3, w3, #2
  40367c:	add	w3, w3, #0x1
  403680:	and	w3, w3, #0xfff00fff
  403684:	eor	w3, w3, w2
  403688:	sdiv	w0, w3, w1
  40368c:	msub	w0, w0, w1, w3
  403690:	add	w0, w0, #0x6
  403694:	add	w3, w0, w0, lsl #2
  403698:	lsl	w3, w3, #2
  40369c:	add	w3, w3, #0x1
  4036a0:	and	w3, w3, #0xfff00fff
  4036a4:	eor	w3, w3, w2
  4036a8:	sdiv	w0, w3, w1
  4036ac:	msub	w0, w0, w1, w3
  4036b0:	add	w0, w0, #0x6
  4036b4:	add	w3, w0, w0, lsl #2
  4036b8:	lsl	w3, w3, #2
  4036bc:	add	w3, w3, #0x1
  4036c0:	and	w3, w3, #0xfff00fff
  4036c4:	eor	w3, w3, w2
  4036c8:	sdiv	w0, w3, w1
  4036cc:	msub	w0, w0, w1, w3
  4036d0:	add	w0, w0, #0x6
  4036d4:	add	w3, w0, w0, lsl #2
  4036d8:	lsl	w3, w3, #2
  4036dc:	add	w3, w3, #0x1
  4036e0:	and	w3, w3, #0xfff00fff
  4036e4:	eor	w3, w3, w2
  4036e8:	sdiv	w0, w3, w1
  4036ec:	msub	w0, w0, w1, w3
  4036f0:	add	w0, w0, #0x6
  4036f4:	add	w3, w0, w0, lsl #2
  4036f8:	lsl	w3, w3, #2
  4036fc:	add	w3, w3, #0x1
  403700:	and	w3, w3, #0xfff00fff
  403704:	eor	w3, w3, w2
  403708:	sdiv	w0, w3, w1
  40370c:	msub	w0, w0, w1, w3
  403710:	add	w0, w0, #0x6
  403714:	add	w3, w0, w0, lsl #2
  403718:	lsl	w3, w3, #2
  40371c:	add	w3, w3, #0x1
  403720:	and	w3, w3, #0xfff00fff
  403724:	eor	w3, w3, w2
  403728:	sdiv	w0, w3, w1
  40372c:	msub	w0, w0, w1, w3
  403730:	add	w0, w0, #0x6
  403734:	add	w3, w0, w0, lsl #2
  403738:	lsl	w3, w3, #2
  40373c:	add	w3, w3, #0x1
  403740:	and	w3, w3, #0xfff00fff
  403744:	eor	w3, w3, w2
  403748:	sdiv	w0, w3, w1
  40374c:	msub	w0, w0, w1, w3
  403750:	add	w0, w0, #0x6
  403754:	add	w3, w0, w0, lsl #2
  403758:	lsl	w3, w3, #2
  40375c:	add	w3, w3, #0x1
  403760:	and	w3, w3, #0xfff00fff
  403764:	eor	w3, w3, w2
  403768:	sdiv	w0, w3, w1
  40376c:	msub	w0, w0, w1, w3
  403770:	add	w0, w0, #0x6
  403774:	add	w3, w0, w0, lsl #2
  403778:	lsl	w3, w3, #2
  40377c:	add	w3, w3, #0x1
  403780:	and	w3, w3, #0xfff00fff
  403784:	eor	w3, w3, w2
  403788:	sdiv	w0, w3, w1
  40378c:	msub	w0, w0, w1, w3
  403790:	add	w0, w0, #0x6
  403794:	add	w3, w0, w0, lsl #2
  403798:	lsl	w3, w3, #2
  40379c:	add	w3, w3, #0x1
  4037a0:	and	w3, w3, #0xfff00fff
  4037a4:	eor	w3, w3, w2
  4037a8:	sdiv	w0, w3, w1
  4037ac:	msub	w0, w0, w1, w3
  4037b0:	add	w0, w0, #0x6
  4037b4:	add	w3, w0, w0, lsl #2
  4037b8:	lsl	w3, w3, #2
  4037bc:	add	w3, w3, #0x1
  4037c0:	and	w3, w3, #0xfff00fff
  4037c4:	eor	w3, w3, w2
  4037c8:	sdiv	w0, w3, w1
  4037cc:	msub	w0, w0, w1, w3
  4037d0:	add	w0, w0, #0x6
  4037d4:	add	w3, w0, w0, lsl #2
  4037d8:	lsl	w3, w3, #2
  4037dc:	add	w3, w3, #0x1
  4037e0:	and	w3, w3, #0xfff00fff
  4037e4:	eor	w3, w3, w2
  4037e8:	sdiv	w0, w3, w1
  4037ec:	msub	w0, w0, w1, w3
  4037f0:	add	w0, w0, #0x6
  4037f4:	add	w3, w0, w0, lsl #2
  4037f8:	lsl	w3, w3, #2
  4037fc:	add	w3, w3, #0x1
  403800:	and	w3, w3, #0xfff00fff
  403804:	eor	w3, w3, w2
  403808:	sdiv	w0, w3, w1
  40380c:	msub	w0, w0, w1, w3
  403810:	add	w0, w0, #0x6
  403814:	add	w3, w0, w0, lsl #2
  403818:	lsl	w3, w3, #2
  40381c:	add	w3, w3, #0x1
  403820:	and	w3, w3, #0xfff00fff
  403824:	eor	w3, w3, w2
  403828:	sdiv	w0, w3, w1
  40382c:	msub	w0, w0, w1, w3
  403830:	add	w0, w0, #0x6
  403834:	add	w3, w0, w0, lsl #2
  403838:	lsl	w3, w3, #2
  40383c:	add	w3, w3, #0x1
  403840:	and	w3, w3, #0xfff00fff
  403844:	eor	w3, w3, w2
  403848:	sdiv	w0, w3, w1
  40384c:	msub	w0, w0, w1, w3
  403850:	add	w0, w0, #0x6
  403854:	add	w3, w0, w0, lsl #2
  403858:	lsl	w3, w3, #2
  40385c:	add	w3, w3, #0x1
  403860:	and	w3, w3, #0xfff00fff
  403864:	eor	w3, w3, w2
  403868:	sdiv	w0, w3, w1
  40386c:	msub	w0, w0, w1, w3
  403870:	add	w0, w0, #0x6
  403874:	add	w3, w0, w0, lsl #2
  403878:	lsl	w3, w3, #2
  40387c:	add	w3, w3, #0x1
  403880:	and	w3, w3, #0xfff00fff
  403884:	eor	w3, w3, w2
  403888:	sdiv	w0, w3, w1
  40388c:	msub	w0, w0, w1, w3
  403890:	add	w0, w0, #0x6
  403894:	add	w3, w0, w0, lsl #2
  403898:	lsl	w3, w3, #2
  40389c:	add	w3, w3, #0x1
  4038a0:	and	w3, w3, #0xfff00fff
  4038a4:	eor	w3, w3, w2
  4038a8:	sdiv	w0, w3, w1
  4038ac:	msub	w0, w0, w1, w3
  4038b0:	add	w0, w0, #0x6
  4038b4:	add	w3, w0, w0, lsl #2
  4038b8:	lsl	w3, w3, #2
  4038bc:	add	w3, w3, #0x1
  4038c0:	and	w3, w3, #0xfff00fff
  4038c4:	eor	w3, w3, w2
  4038c8:	sdiv	w0, w3, w1
  4038cc:	msub	w0, w0, w1, w3
  4038d0:	add	w0, w0, #0x6
  4038d4:	add	w3, w0, w0, lsl #2
  4038d8:	lsl	w3, w3, #2
  4038dc:	add	w3, w3, #0x1
  4038e0:	and	w3, w3, #0xfff00fff
  4038e4:	eor	w3, w3, w2
  4038e8:	sdiv	w0, w3, w1
  4038ec:	msub	w0, w0, w1, w3
  4038f0:	add	w0, w0, #0x6
  4038f4:	add	w3, w0, w0, lsl #2
  4038f8:	lsl	w3, w3, #2
  4038fc:	add	w3, w3, #0x1
  403900:	and	w3, w3, #0xfff00fff
  403904:	eor	w3, w3, w2
  403908:	sdiv	w0, w3, w1
  40390c:	msub	w0, w0, w1, w3
  403910:	add	w0, w0, #0x6
  403914:	add	w3, w0, w0, lsl #2
  403918:	lsl	w3, w3, #2
  40391c:	add	w3, w3, #0x1
  403920:	and	w3, w3, #0xfff00fff
  403924:	eor	w3, w3, w2
  403928:	sdiv	w0, w3, w1
  40392c:	msub	w0, w0, w1, w3
  403930:	add	w0, w0, #0x6
  403934:	add	w3, w0, w0, lsl #2
  403938:	lsl	w3, w3, #2
  40393c:	add	w3, w3, #0x1
  403940:	and	w3, w3, #0xfff00fff
  403944:	eor	w3, w3, w2
  403948:	sdiv	w0, w3, w1
  40394c:	msub	w0, w0, w1, w3
  403950:	add	w0, w0, #0x6
  403954:	add	w3, w0, w0, lsl #2
  403958:	lsl	w3, w3, #2
  40395c:	add	w3, w3, #0x1
  403960:	and	w3, w3, #0xfff00fff
  403964:	eor	w3, w3, w2
  403968:	sdiv	w0, w3, w1
  40396c:	msub	w0, w0, w1, w3
  403970:	add	w0, w0, #0x6
  403974:	add	w3, w0, w0, lsl #2
  403978:	lsl	w3, w3, #2
  40397c:	add	w3, w3, #0x1
  403980:	and	w3, w3, #0xfff00fff
  403984:	eor	w3, w3, w2
  403988:	sdiv	w0, w3, w1
  40398c:	msub	w0, w0, w1, w3
  403990:	add	w0, w0, #0x6
  403994:	add	w3, w0, w0, lsl #2
  403998:	lsl	w3, w3, #2
  40399c:	add	w3, w3, #0x1
  4039a0:	and	w3, w3, #0xfff00fff
  4039a4:	eor	w3, w3, w2
  4039a8:	sdiv	w0, w3, w1
  4039ac:	msub	w0, w0, w1, w3
  4039b0:	add	w0, w0, #0x6
  4039b4:	add	w3, w0, w0, lsl #2
  4039b8:	lsl	w3, w3, #2
  4039bc:	add	w3, w3, #0x1
  4039c0:	and	w3, w3, #0xfff00fff
  4039c4:	eor	w3, w3, w2
  4039c8:	sdiv	w0, w3, w1
  4039cc:	msub	w0, w0, w1, w3
  4039d0:	add	w0, w0, #0x6
  4039d4:	add	w3, w0, w0, lsl #2
  4039d8:	lsl	w3, w3, #2
  4039dc:	add	w3, w3, #0x1
  4039e0:	and	w3, w3, #0xfff00fff
  4039e4:	eor	w3, w3, w2
  4039e8:	sdiv	w0, w3, w1
  4039ec:	msub	w0, w0, w1, w3
  4039f0:	add	w0, w0, #0x6
  4039f4:	add	w3, w0, w0, lsl #2
  4039f8:	lsl	w3, w3, #2
  4039fc:	add	w3, w3, #0x1
  403a00:	and	w3, w3, #0xfff00fff
  403a04:	eor	w3, w3, w2
  403a08:	sdiv	w0, w3, w1
  403a0c:	msub	w0, w0, w1, w3
  403a10:	add	w0, w0, #0x6
  403a14:	add	w3, w0, w0, lsl #2
  403a18:	lsl	w3, w3, #2
  403a1c:	add	w3, w3, #0x1
  403a20:	and	w3, w3, #0xfff00fff
  403a24:	eor	w3, w3, w2
  403a28:	sdiv	w0, w3, w1
  403a2c:	msub	w0, w0, w1, w3
  403a30:	add	w0, w0, #0x6
  403a34:	add	w3, w0, w0, lsl #2
  403a38:	lsl	w3, w3, #2
  403a3c:	add	w3, w3, #0x1
  403a40:	and	w3, w3, #0xfff00fff
  403a44:	eor	w3, w3, w2
  403a48:	sdiv	w0, w3, w1
  403a4c:	msub	w0, w0, w1, w3
  403a50:	add	w0, w0, #0x6
  403a54:	add	w3, w0, w0, lsl #2
  403a58:	lsl	w3, w3, #2
  403a5c:	add	w3, w3, #0x1
  403a60:	and	w3, w3, #0xfff00fff
  403a64:	eor	w3, w3, w2
  403a68:	sdiv	w0, w3, w1
  403a6c:	msub	w0, w0, w1, w3
  403a70:	add	w0, w0, #0x6
  403a74:	add	w3, w0, w0, lsl #2
  403a78:	lsl	w3, w3, #2
  403a7c:	add	w3, w3, #0x1
  403a80:	and	w3, w3, #0xfff00fff
  403a84:	eor	w3, w3, w2
  403a88:	sdiv	w0, w3, w1
  403a8c:	msub	w0, w0, w1, w3
  403a90:	add	w0, w0, #0x6
  403a94:	add	w3, w0, w0, lsl #2
  403a98:	lsl	w3, w3, #2
  403a9c:	add	w3, w3, #0x1
  403aa0:	and	w3, w3, #0xfff00fff
  403aa4:	eor	w3, w3, w2
  403aa8:	sdiv	w0, w3, w1
  403aac:	msub	w0, w0, w1, w3
  403ab0:	add	w0, w0, #0x6
  403ab4:	add	w3, w0, w0, lsl #2
  403ab8:	lsl	w3, w3, #2
  403abc:	add	w3, w3, #0x1
  403ac0:	and	w3, w3, #0xfff00fff
  403ac4:	eor	w3, w3, w2
  403ac8:	sdiv	w0, w3, w1
  403acc:	msub	w0, w0, w1, w3
  403ad0:	add	w0, w0, #0x6
  403ad4:	add	w3, w0, w0, lsl #2
  403ad8:	lsl	w3, w3, #2
  403adc:	add	w3, w3, #0x1
  403ae0:	and	w3, w3, #0xfff00fff
  403ae4:	eor	w3, w3, w2
  403ae8:	sdiv	w0, w3, w1
  403aec:	msub	w0, w0, w1, w3
  403af0:	add	w0, w0, #0x6
  403af4:	add	w3, w0, w0, lsl #2
  403af8:	lsl	w3, w3, #2
  403afc:	add	w3, w3, #0x1
  403b00:	and	w3, w3, #0xfff00fff
  403b04:	eor	w3, w3, w2
  403b08:	sdiv	w0, w3, w1
  403b0c:	msub	w0, w0, w1, w3
  403b10:	add	w0, w0, #0x6
  403b14:	add	w3, w0, w0, lsl #2
  403b18:	lsl	w3, w3, #2
  403b1c:	add	w3, w3, #0x1
  403b20:	and	w3, w3, #0xfff00fff
  403b24:	eor	w3, w3, w2
  403b28:	sdiv	w0, w3, w1
  403b2c:	msub	w0, w0, w1, w3
  403b30:	add	w0, w0, #0x6
  403b34:	add	w3, w0, w0, lsl #2
  403b38:	lsl	w3, w3, #2
  403b3c:	add	w3, w3, #0x1
  403b40:	and	w3, w3, #0xfff00fff
  403b44:	eor	w3, w3, w2
  403b48:	sdiv	w0, w3, w1
  403b4c:	msub	w0, w0, w1, w3
  403b50:	add	w0, w0, #0x6
  403b54:	add	w3, w0, w0, lsl #2
  403b58:	lsl	w3, w3, #2
  403b5c:	add	w3, w3, #0x1
  403b60:	and	w3, w3, #0xfff00fff
  403b64:	eor	w3, w3, w2
  403b68:	sdiv	w0, w3, w1
  403b6c:	msub	w0, w0, w1, w3
  403b70:	add	w0, w0, #0x6
  403b74:	add	w3, w0, w0, lsl #2
  403b78:	lsl	w3, w3, #2
  403b7c:	add	w3, w3, #0x1
  403b80:	and	w3, w3, #0xfff00fff
  403b84:	eor	w3, w3, w2
  403b88:	sdiv	w0, w3, w1
  403b8c:	msub	w0, w0, w1, w3
  403b90:	add	w0, w0, #0x6
  403b94:	add	w3, w0, w0, lsl #2
  403b98:	lsl	w3, w3, #2
  403b9c:	add	w3, w3, #0x1
  403ba0:	and	w3, w3, #0xfff00fff
  403ba4:	eor	w3, w3, w2
  403ba8:	sdiv	w0, w3, w1
  403bac:	msub	w0, w0, w1, w3
  403bb0:	add	w0, w0, #0x6
  403bb4:	add	w3, w0, w0, lsl #2
  403bb8:	lsl	w3, w3, #2
  403bbc:	add	w3, w3, #0x1
  403bc0:	and	w3, w3, #0xfff00fff
  403bc4:	eor	w3, w3, w2
  403bc8:	sdiv	w0, w3, w1
  403bcc:	msub	w0, w0, w1, w3
  403bd0:	add	w0, w0, #0x6
  403bd4:	add	w3, w0, w0, lsl #2
  403bd8:	lsl	w3, w3, #2
  403bdc:	add	w3, w3, #0x1
  403be0:	and	w3, w3, #0xfff00fff
  403be4:	eor	w3, w3, w2
  403be8:	sdiv	w0, w3, w1
  403bec:	msub	w0, w0, w1, w3
  403bf0:	add	w0, w0, #0x6
  403bf4:	add	w3, w0, w0, lsl #2
  403bf8:	lsl	w3, w3, #2
  403bfc:	add	w3, w3, #0x1
  403c00:	and	w3, w3, #0xfff00fff
  403c04:	eor	w3, w3, w2
  403c08:	sdiv	w0, w3, w1
  403c0c:	msub	w0, w0, w1, w3
  403c10:	add	w0, w0, #0x6
  403c14:	add	w3, w0, w0, lsl #2
  403c18:	lsl	w3, w3, #2
  403c1c:	add	w3, w3, #0x1
  403c20:	and	w3, w3, #0xfff00fff
  403c24:	eor	w3, w3, w2
  403c28:	sdiv	w0, w3, w1
  403c2c:	msub	w0, w0, w1, w3
  403c30:	add	w0, w0, #0x6
  403c34:	add	w3, w0, w0, lsl #2
  403c38:	lsl	w3, w3, #2
  403c3c:	add	w3, w3, #0x1
  403c40:	and	w3, w3, #0xfff00fff
  403c44:	eor	w3, w3, w2
  403c48:	sdiv	w0, w3, w1
  403c4c:	msub	w0, w0, w1, w3
  403c50:	add	w0, w0, #0x6
  403c54:	add	w3, w0, w0, lsl #2
  403c58:	lsl	w3, w3, #2
  403c5c:	add	w3, w3, #0x1
  403c60:	and	w3, w3, #0xfff00fff
  403c64:	eor	w3, w3, w2
  403c68:	sdiv	w0, w3, w1
  403c6c:	msub	w0, w0, w1, w3
  403c70:	add	w0, w0, #0x6
  403c74:	add	w3, w0, w0, lsl #2
  403c78:	lsl	w3, w3, #2
  403c7c:	add	w3, w3, #0x1
  403c80:	and	w3, w3, #0xfff00fff
  403c84:	eor	w3, w3, w2
  403c88:	sdiv	w0, w3, w1
  403c8c:	msub	w0, w0, w1, w3
  403c90:	add	w0, w0, #0x6
  403c94:	add	w3, w0, w0, lsl #2
  403c98:	lsl	w3, w3, #2
  403c9c:	add	w3, w3, #0x1
  403ca0:	and	w3, w3, #0xfff00fff
  403ca4:	eor	w3, w3, w2
  403ca8:	sdiv	w0, w3, w1
  403cac:	msub	w0, w0, w1, w3
  403cb0:	add	w0, w0, #0x6
  403cb4:	add	w3, w0, w0, lsl #2
  403cb8:	lsl	w3, w3, #2
  403cbc:	add	w3, w3, #0x1
  403cc0:	and	w3, w3, #0xfff00fff
  403cc4:	eor	w3, w3, w2
  403cc8:	sdiv	w0, w3, w1
  403ccc:	msub	w0, w0, w1, w3
  403cd0:	add	w0, w0, #0x6
  403cd4:	add	w3, w0, w0, lsl #2
  403cd8:	lsl	w3, w3, #2
  403cdc:	add	w3, w3, #0x1
  403ce0:	and	w3, w3, #0xfff00fff
  403ce4:	eor	w3, w3, w2
  403ce8:	sdiv	w0, w3, w1
  403cec:	msub	w0, w0, w1, w3
  403cf0:	add	w0, w0, #0x6
  403cf4:	add	w3, w0, w0, lsl #2
  403cf8:	lsl	w3, w3, #2
  403cfc:	add	w3, w3, #0x1
  403d00:	and	w3, w3, #0xfff00fff
  403d04:	eor	w3, w3, w2
  403d08:	sdiv	w0, w3, w1
  403d0c:	msub	w0, w0, w1, w3
  403d10:	add	w0, w0, #0x6
  403d14:	add	w3, w0, w0, lsl #2
  403d18:	lsl	w3, w3, #2
  403d1c:	add	w3, w3, #0x1
  403d20:	and	w3, w3, #0xfff00fff
  403d24:	eor	w3, w3, w2
  403d28:	sdiv	w0, w3, w1
  403d2c:	msub	w0, w0, w1, w3
  403d30:	add	w0, w0, #0x6
  403d34:	add	w3, w0, w0, lsl #2
  403d38:	lsl	w3, w3, #2
  403d3c:	add	w3, w3, #0x1
  403d40:	and	w3, w3, #0xfff00fff
  403d44:	eor	w3, w3, w2
  403d48:	sdiv	w0, w3, w1
  403d4c:	msub	w0, w0, w1, w3
  403d50:	add	w0, w0, #0x6
  403d54:	add	w3, w0, w0, lsl #2
  403d58:	lsl	w3, w3, #2
  403d5c:	add	w3, w3, #0x1
  403d60:	and	w3, w3, #0xfff00fff
  403d64:	eor	w3, w3, w2
  403d68:	sdiv	w0, w3, w1
  403d6c:	msub	w0, w0, w1, w3
  403d70:	add	w0, w0, #0x6
  403d74:	add	w3, w0, w0, lsl #2
  403d78:	lsl	w3, w3, #2
  403d7c:	add	w3, w3, #0x1
  403d80:	and	w3, w3, #0xfff00fff
  403d84:	eor	w3, w3, w2
  403d88:	sdiv	w0, w3, w1
  403d8c:	msub	w0, w0, w1, w3
  403d90:	add	w0, w0, #0x6
  403d94:	add	w3, w0, w0, lsl #2
  403d98:	lsl	w3, w3, #2
  403d9c:	add	w3, w3, #0x1
  403da0:	and	w3, w3, #0xfff00fff
  403da4:	eor	w3, w3, w2
  403da8:	sdiv	w0, w3, w1
  403dac:	msub	w0, w0, w1, w3
  403db0:	add	w0, w0, #0x6
  403db4:	add	w3, w0, w0, lsl #2
  403db8:	lsl	w3, w3, #2
  403dbc:	add	w3, w3, #0x1
  403dc0:	and	w3, w3, #0xfff00fff
  403dc4:	eor	w3, w3, w2
  403dc8:	sdiv	w0, w3, w1
  403dcc:	msub	w0, w0, w1, w3
  403dd0:	add	w0, w0, #0x6
  403dd4:	add	w3, w0, w0, lsl #2
  403dd8:	lsl	w3, w3, #2
  403ddc:	add	w3, w3, #0x1
  403de0:	and	w3, w3, #0xfff00fff
  403de4:	eor	w3, w3, w2
  403de8:	sdiv	w0, w3, w1
  403dec:	msub	w0, w0, w1, w3
  403df0:	add	w0, w0, #0x6
  403df4:	add	w3, w0, w0, lsl #2
  403df8:	lsl	w3, w3, #2
  403dfc:	add	w3, w3, #0x1
  403e00:	and	w3, w3, #0xfff00fff
  403e04:	eor	w3, w3, w2
  403e08:	sdiv	w0, w3, w1
  403e0c:	msub	w0, w0, w1, w3
  403e10:	add	w0, w0, #0x6
  403e14:	add	w3, w0, w0, lsl #2
  403e18:	lsl	w3, w3, #2
  403e1c:	add	w3, w3, #0x1
  403e20:	and	w3, w3, #0xfff00fff
  403e24:	eor	w3, w3, w2
  403e28:	sdiv	w0, w3, w1
  403e2c:	msub	w0, w0, w1, w3
  403e30:	add	w0, w0, #0x6
  403e34:	add	w3, w0, w0, lsl #2
  403e38:	lsl	w3, w3, #2
  403e3c:	add	w3, w3, #0x1
  403e40:	and	w3, w3, #0xfff00fff
  403e44:	eor	w3, w3, w2
  403e48:	sdiv	w0, w3, w1
  403e4c:	msub	w0, w0, w1, w3
  403e50:	add	w0, w0, #0x6
  403e54:	add	w3, w0, w0, lsl #2
  403e58:	lsl	w3, w3, #2
  403e5c:	add	w3, w3, #0x1
  403e60:	and	w3, w3, #0xfff00fff
  403e64:	eor	w3, w3, w2
  403e68:	sdiv	w0, w3, w1
  403e6c:	msub	w0, w0, w1, w3
  403e70:	add	w0, w0, #0x6
  403e74:	add	w3, w0, w0, lsl #2
  403e78:	lsl	w3, w3, #2
  403e7c:	add	w3, w3, #0x1
  403e80:	and	w3, w3, #0xfff00fff
  403e84:	eor	w3, w3, w2
  403e88:	sdiv	w0, w3, w1
  403e8c:	msub	w0, w0, w1, w3
  403e90:	add	w0, w0, #0x6
  403e94:	add	w3, w0, w0, lsl #2
  403e98:	lsl	w3, w3, #2
  403e9c:	add	w3, w3, #0x1
  403ea0:	and	w3, w3, #0xfff00fff
  403ea4:	eor	w3, w3, w2
  403ea8:	sdiv	w0, w3, w1
  403eac:	msub	w0, w0, w1, w3
  403eb0:	add	w0, w0, #0x6
  403eb4:	add	w3, w0, w0, lsl #2
  403eb8:	lsl	w3, w3, #2
  403ebc:	add	w3, w3, #0x1
  403ec0:	and	w3, w3, #0xfff00fff
  403ec4:	eor	w3, w3, w2
  403ec8:	sdiv	w0, w3, w1
  403ecc:	msub	w0, w0, w1, w3
  403ed0:	add	w0, w0, #0x6
  403ed4:	add	w3, w0, w0, lsl #2
  403ed8:	lsl	w3, w3, #2
  403edc:	add	w3, w3, #0x1
  403ee0:	and	w3, w3, #0xfff00fff
  403ee4:	eor	w3, w3, w2
  403ee8:	sdiv	w0, w3, w1
  403eec:	msub	w0, w0, w1, w3
  403ef0:	add	w0, w0, #0x6
  403ef4:	add	w3, w0, w0, lsl #2
  403ef8:	lsl	w3, w3, #2
  403efc:	add	w3, w3, #0x1
  403f00:	and	w3, w3, #0xfff00fff
  403f04:	eor	w3, w3, w2
  403f08:	sdiv	w0, w3, w1
  403f0c:	msub	w0, w0, w1, w3
  403f10:	add	w0, w0, #0x6
  403f14:	add	w3, w0, w0, lsl #2
  403f18:	lsl	w3, w3, #2
  403f1c:	add	w3, w3, #0x1
  403f20:	and	w3, w3, #0xfff00fff
  403f24:	eor	w3, w3, w2
  403f28:	sdiv	w0, w3, w1
  403f2c:	msub	w0, w0, w1, w3
  403f30:	add	w0, w0, #0x6
  403f34:	add	w3, w0, w0, lsl #2
  403f38:	lsl	w3, w3, #2
  403f3c:	add	w3, w3, #0x1
  403f40:	and	w3, w3, #0xfff00fff
  403f44:	eor	w3, w3, w2
  403f48:	sdiv	w0, w3, w1
  403f4c:	msub	w0, w0, w1, w3
  403f50:	add	w0, w0, #0x6
  403f54:	add	w3, w0, w0, lsl #2
  403f58:	lsl	w3, w3, #2
  403f5c:	add	w3, w3, #0x1
  403f60:	and	w3, w3, #0xfff00fff
  403f64:	eor	w3, w3, w2
  403f68:	sdiv	w0, w3, w1
  403f6c:	msub	w0, w0, w1, w3
  403f70:	add	w0, w0, #0x6
  403f74:	add	w3, w0, w0, lsl #2
  403f78:	lsl	w3, w3, #2
  403f7c:	add	w3, w3, #0x1
  403f80:	and	w3, w3, #0xfff00fff
  403f84:	eor	w3, w3, w2
  403f88:	sdiv	w0, w3, w1
  403f8c:	msub	w0, w0, w1, w3
  403f90:	add	w0, w0, #0x6
  403f94:	add	w3, w0, w0, lsl #2
  403f98:	lsl	w3, w3, #2
  403f9c:	add	w3, w3, #0x1
  403fa0:	and	w3, w3, #0xfff00fff
  403fa4:	eor	w3, w3, w2
  403fa8:	sdiv	w0, w3, w1
  403fac:	msub	w0, w0, w1, w3
  403fb0:	add	w0, w0, #0x6
  403fb4:	add	w3, w0, w0, lsl #2
  403fb8:	lsl	w3, w3, #2
  403fbc:	add	w3, w3, #0x1
  403fc0:	and	w3, w3, #0xfff00fff
  403fc4:	eor	w3, w3, w2
  403fc8:	sdiv	w0, w3, w1
  403fcc:	msub	w0, w0, w1, w3
  403fd0:	add	w0, w0, #0x6
  403fd4:	add	w3, w0, w0, lsl #2
  403fd8:	lsl	w3, w3, #2
  403fdc:	add	w3, w3, #0x1
  403fe0:	and	w3, w3, #0xfff00fff
  403fe4:	eor	w3, w3, w2
  403fe8:	sdiv	w0, w3, w1
  403fec:	msub	w0, w0, w1, w3
  403ff0:	add	w0, w0, #0x6
  403ff4:	add	w3, w0, w0, lsl #2
  403ff8:	lsl	w3, w3, #2
  403ffc:	add	w3, w3, #0x1
  404000:	and	w3, w3, #0xfff00fff
  404004:	eor	w3, w3, w2
  404008:	sdiv	w0, w3, w1
  40400c:	msub	w0, w0, w1, w3
  404010:	add	w0, w0, #0x6
  404014:	add	w3, w0, w0, lsl #2
  404018:	lsl	w3, w3, #2
  40401c:	add	w3, w3, #0x1
  404020:	and	w3, w3, #0xfff00fff
  404024:	eor	w3, w3, w2
  404028:	sdiv	w0, w3, w1
  40402c:	msub	w0, w0, w1, w3
  404030:	add	w0, w0, #0x6
  404034:	add	w3, w0, w0, lsl #2
  404038:	lsl	w3, w3, #2
  40403c:	add	w3, w3, #0x1
  404040:	and	w3, w3, #0xfff00fff
  404044:	eor	w3, w3, w2
  404048:	sdiv	w0, w3, w1
  40404c:	msub	w0, w0, w1, w3
  404050:	add	w0, w0, #0x6
  404054:	add	w3, w0, w0, lsl #2
  404058:	lsl	w3, w3, #2
  40405c:	add	w3, w3, #0x1
  404060:	and	w3, w3, #0xfff00fff
  404064:	eor	w3, w3, w2
  404068:	sdiv	w0, w3, w1
  40406c:	msub	w0, w0, w1, w3
  404070:	add	w0, w0, #0x6
  404074:	add	w3, w0, w0, lsl #2
  404078:	lsl	w3, w3, #2
  40407c:	add	w3, w3, #0x1
  404080:	and	w3, w3, #0xfff00fff
  404084:	eor	w3, w3, w2
  404088:	sdiv	w0, w3, w1
  40408c:	msub	w0, w0, w1, w3
  404090:	add	w0, w0, #0x6
  404094:	add	w3, w0, w0, lsl #2
  404098:	lsl	w3, w3, #2
  40409c:	add	w3, w3, #0x1
  4040a0:	and	w3, w3, #0xfff00fff
  4040a4:	eor	w3, w3, w2
  4040a8:	sdiv	w0, w3, w1
  4040ac:	msub	w0, w0, w1, w3
  4040b0:	add	w0, w0, #0x6
  4040b4:	add	w3, w0, w0, lsl #2
  4040b8:	lsl	w3, w3, #2
  4040bc:	add	w3, w3, #0x1
  4040c0:	and	w3, w3, #0xfff00fff
  4040c4:	eor	w3, w3, w2
  4040c8:	sdiv	w0, w3, w1
  4040cc:	msub	w0, w0, w1, w3
  4040d0:	add	w0, w0, #0x6
  4040d4:	add	w3, w0, w0, lsl #2
  4040d8:	lsl	w3, w3, #2
  4040dc:	add	w3, w3, #0x1
  4040e0:	and	w3, w3, #0xfff00fff
  4040e4:	eor	w3, w3, w2
  4040e8:	sdiv	w0, w3, w1
  4040ec:	msub	w0, w0, w1, w3
  4040f0:	add	w0, w0, #0x6
  4040f4:	add	w3, w0, w0, lsl #2
  4040f8:	lsl	w3, w3, #2
  4040fc:	add	w3, w3, #0x1
  404100:	and	w3, w3, #0xfff00fff
  404104:	eor	w3, w3, w2
  404108:	sdiv	w0, w3, w1
  40410c:	msub	w0, w0, w1, w3
  404110:	add	w0, w0, #0x6
  404114:	add	w3, w0, w0, lsl #2
  404118:	lsl	w3, w3, #2
  40411c:	add	w3, w3, #0x1
  404120:	and	w3, w3, #0xfff00fff
  404124:	eor	w3, w3, w2
  404128:	sdiv	w0, w3, w1
  40412c:	msub	w0, w0, w1, w3
  404130:	add	w0, w0, #0x6
  404134:	add	w3, w0, w0, lsl #2
  404138:	lsl	w3, w3, #2
  40413c:	add	w3, w3, #0x1
  404140:	and	w3, w3, #0xfff00fff
  404144:	eor	w3, w3, w2
  404148:	sdiv	w0, w3, w1
  40414c:	msub	w0, w0, w1, w3
  404150:	add	w0, w0, #0x6
  404154:	add	w3, w0, w0, lsl #2
  404158:	lsl	w3, w3, #2
  40415c:	add	w3, w3, #0x1
  404160:	and	w3, w3, #0xfff00fff
  404164:	eor	w3, w3, w2
  404168:	sdiv	w0, w3, w1
  40416c:	msub	w0, w0, w1, w3
  404170:	add	w0, w0, #0x6
  404174:	add	w3, w0, w0, lsl #2
  404178:	lsl	w3, w3, #2
  40417c:	add	w3, w3, #0x1
  404180:	and	w3, w3, #0xfff00fff
  404184:	eor	w3, w3, w2
  404188:	sdiv	w0, w3, w1
  40418c:	msub	w0, w0, w1, w3
  404190:	add	w0, w0, #0x6
  404194:	add	w3, w0, w0, lsl #2
  404198:	lsl	w3, w3, #2
  40419c:	add	w3, w3, #0x1
  4041a0:	and	w3, w3, #0xfff00fff
  4041a4:	eor	w3, w3, w2
  4041a8:	sdiv	w0, w3, w1
  4041ac:	msub	w0, w0, w1, w3
  4041b0:	add	w0, w0, #0x6
  4041b4:	add	w3, w0, w0, lsl #2
  4041b8:	lsl	w3, w3, #2
  4041bc:	add	w3, w3, #0x1
  4041c0:	and	w3, w3, #0xfff00fff
  4041c4:	eor	w3, w3, w2
  4041c8:	sdiv	w0, w3, w1
  4041cc:	msub	w0, w0, w1, w3
  4041d0:	add	w0, w0, #0x6
  4041d4:	add	w3, w0, w0, lsl #2
  4041d8:	lsl	w3, w3, #2
  4041dc:	add	w3, w3, #0x1
  4041e0:	and	w3, w3, #0xfff00fff
  4041e4:	eor	w3, w3, w2
  4041e8:	sdiv	w0, w3, w1
  4041ec:	msub	w0, w0, w1, w3
  4041f0:	add	w0, w0, #0x6
  4041f4:	add	w3, w0, w0, lsl #2
  4041f8:	lsl	w3, w3, #2
  4041fc:	add	w3, w3, #0x1
  404200:	and	w3, w3, #0xfff00fff
  404204:	eor	w3, w3, w2
  404208:	sdiv	w0, w3, w1
  40420c:	msub	w0, w0, w1, w3
  404210:	add	w0, w0, #0x6
  404214:	add	w3, w0, w0, lsl #2
  404218:	lsl	w3, w3, #2
  40421c:	add	w3, w3, #0x1
  404220:	and	w3, w3, #0xfff00fff
  404224:	eor	w3, w3, w2
  404228:	sdiv	w0, w3, w1
  40422c:	msub	w0, w0, w1, w3
  404230:	add	w0, w0, #0x6
  404234:	add	w3, w0, w0, lsl #2
  404238:	lsl	w3, w3, #2
  40423c:	add	w3, w3, #0x1
  404240:	and	w3, w3, #0xfff00fff
  404244:	eor	w3, w3, w2
  404248:	sdiv	w0, w3, w1
  40424c:	msub	w0, w0, w1, w3
  404250:	add	w0, w0, #0x6
  404254:	add	w3, w0, w0, lsl #2
  404258:	lsl	w3, w3, #2
  40425c:	add	w3, w3, #0x1
  404260:	and	w3, w3, #0xfff00fff
  404264:	eor	w3, w3, w2
  404268:	sdiv	w0, w3, w1
  40426c:	msub	w0, w0, w1, w3
  404270:	add	w0, w0, #0x6
  404274:	add	w3, w0, w0, lsl #2
  404278:	lsl	w3, w3, #2
  40427c:	add	w3, w3, #0x1
  404280:	and	w3, w3, #0xfff00fff
  404284:	eor	w3, w3, w2
  404288:	sdiv	w0, w3, w1
  40428c:	msub	w0, w0, w1, w3
  404290:	add	w0, w0, #0x6
  404294:	add	w3, w0, w0, lsl #2
  404298:	lsl	w3, w3, #2
  40429c:	add	w3, w3, #0x1
  4042a0:	and	w3, w3, #0xfff00fff
  4042a4:	eor	w3, w3, w2
  4042a8:	sdiv	w0, w3, w1
  4042ac:	msub	w0, w0, w1, w3
  4042b0:	add	w0, w0, #0x6
  4042b4:	add	w3, w0, w0, lsl #2
  4042b8:	lsl	w3, w3, #2
  4042bc:	add	w3, w3, #0x1
  4042c0:	and	w3, w3, #0xfff00fff
  4042c4:	eor	w3, w3, w2
  4042c8:	sdiv	w0, w3, w1
  4042cc:	msub	w0, w0, w1, w3
  4042d0:	add	w0, w0, #0x6
  4042d4:	add	w3, w0, w0, lsl #2
  4042d8:	lsl	w3, w3, #2
  4042dc:	add	w3, w3, #0x1
  4042e0:	and	w3, w3, #0xfff00fff
  4042e4:	eor	w3, w3, w2
  4042e8:	sdiv	w0, w3, w1
  4042ec:	msub	w0, w0, w1, w3
  4042f0:	add	w0, w0, #0x6
  4042f4:	add	w3, w0, w0, lsl #2
  4042f8:	lsl	w3, w3, #2
  4042fc:	add	w3, w3, #0x1
  404300:	and	w3, w3, #0xfff00fff
  404304:	eor	w3, w3, w2
  404308:	sdiv	w0, w3, w1
  40430c:	msub	w0, w0, w1, w3
  404310:	add	w0, w0, #0x6
  404314:	add	w3, w0, w0, lsl #2
  404318:	lsl	w3, w3, #2
  40431c:	add	w3, w3, #0x1
  404320:	and	w3, w3, #0xfff00fff
  404324:	eor	w3, w3, w2
  404328:	sdiv	w0, w3, w1
  40432c:	msub	w0, w0, w1, w3
  404330:	add	w0, w0, #0x6
  404334:	add	w3, w0, w0, lsl #2
  404338:	lsl	w3, w3, #2
  40433c:	add	w3, w3, #0x1
  404340:	and	w3, w3, #0xfff00fff
  404344:	eor	w3, w3, w2
  404348:	sdiv	w0, w3, w1
  40434c:	msub	w0, w0, w1, w3
  404350:	add	w0, w0, #0x6
  404354:	add	w3, w0, w0, lsl #2
  404358:	lsl	w3, w3, #2
  40435c:	add	w3, w3, #0x1
  404360:	and	w3, w3, #0xfff00fff
  404364:	eor	w3, w3, w2
  404368:	sdiv	w0, w3, w1
  40436c:	msub	w0, w0, w1, w3
  404370:	add	w0, w0, #0x6
  404374:	add	w3, w0, w0, lsl #2
  404378:	lsl	w3, w3, #2
  40437c:	add	w3, w3, #0x1
  404380:	and	w3, w3, #0xfff00fff
  404384:	eor	w3, w3, w2
  404388:	sdiv	w0, w3, w1
  40438c:	msub	w0, w0, w1, w3
  404390:	add	w0, w0, #0x6
  404394:	add	w3, w0, w0, lsl #2
  404398:	lsl	w3, w3, #2
  40439c:	add	w3, w3, #0x1
  4043a0:	and	w3, w3, #0xfff00fff
  4043a4:	eor	w3, w3, w2
  4043a8:	sdiv	w0, w3, w1
  4043ac:	msub	w0, w0, w1, w3
  4043b0:	add	w0, w0, #0x6
  4043b4:	add	w3, w0, w0, lsl #2
  4043b8:	lsl	w3, w3, #2
  4043bc:	add	w3, w3, #0x1
  4043c0:	and	w3, w3, #0xfff00fff
  4043c4:	eor	w3, w3, w2
  4043c8:	sdiv	w0, w3, w1
  4043cc:	msub	w0, w0, w1, w3
  4043d0:	add	w0, w0, #0x6
  4043d4:	add	w3, w0, w0, lsl #2
  4043d8:	lsl	w3, w3, #2
  4043dc:	add	w3, w3, #0x1
  4043e0:	and	w3, w3, #0xfff00fff
  4043e4:	eor	w3, w3, w2
  4043e8:	sdiv	w0, w3, w1
  4043ec:	msub	w0, w0, w1, w3
  4043f0:	add	w0, w0, #0x6
  4043f4:	add	w3, w0, w0, lsl #2
  4043f8:	lsl	w3, w3, #2
  4043fc:	add	w3, w3, #0x1
  404400:	and	w3, w3, #0xfff00fff
  404404:	eor	w3, w3, w2
  404408:	sdiv	w0, w3, w1
  40440c:	msub	w0, w0, w1, w3
  404410:	add	w0, w0, #0x6
  404414:	add	w3, w0, w0, lsl #2
  404418:	lsl	w3, w3, #2
  40441c:	add	w3, w3, #0x1
  404420:	and	w3, w3, #0xfff00fff
  404424:	eor	w3, w3, w2
  404428:	sdiv	w0, w3, w1
  40442c:	msub	w0, w0, w1, w3
  404430:	add	w0, w0, #0x6
  404434:	add	w3, w0, w0, lsl #2
  404438:	lsl	w3, w3, #2
  40443c:	add	w3, w3, #0x1
  404440:	and	w3, w3, #0xfff00fff
  404444:	eor	w3, w3, w2
  404448:	sdiv	w0, w3, w1
  40444c:	msub	w0, w0, w1, w3
  404450:	add	w0, w0, #0x6
  404454:	add	w3, w0, w0, lsl #2
  404458:	lsl	w3, w3, #2
  40445c:	add	w3, w3, #0x1
  404460:	and	w3, w3, #0xfff00fff
  404464:	eor	w3, w3, w2
  404468:	sdiv	w0, w3, w1
  40446c:	msub	w0, w0, w1, w3
  404470:	add	w0, w0, #0x6
  404474:	add	w3, w0, w0, lsl #2
  404478:	lsl	w3, w3, #2
  40447c:	add	w3, w3, #0x1
  404480:	and	w3, w3, #0xfff00fff
  404484:	eor	w3, w3, w2
  404488:	sdiv	w0, w3, w1
  40448c:	msub	w0, w0, w1, w3
  404490:	add	w0, w0, #0x6
  404494:	add	w3, w0, w0, lsl #2
  404498:	lsl	w3, w3, #2
  40449c:	add	w3, w3, #0x1
  4044a0:	and	w3, w3, #0xfff00fff
  4044a4:	eor	w3, w3, w2
  4044a8:	sdiv	w0, w3, w1
  4044ac:	msub	w0, w0, w1, w3
  4044b0:	add	w0, w0, #0x6
  4044b4:	add	w3, w0, w0, lsl #2
  4044b8:	lsl	w3, w3, #2
  4044bc:	add	w3, w3, #0x1
  4044c0:	and	w3, w3, #0xfff00fff
  4044c4:	eor	w3, w3, w2
  4044c8:	sdiv	w0, w3, w1
  4044cc:	msub	w0, w0, w1, w3
  4044d0:	add	w0, w0, #0x6
  4044d4:	add	w3, w0, w0, lsl #2
  4044d8:	lsl	w3, w3, #2
  4044dc:	add	w3, w3, #0x1
  4044e0:	and	w3, w3, #0xfff00fff
  4044e4:	eor	w3, w3, w2
  4044e8:	sdiv	w0, w3, w1
  4044ec:	msub	w0, w0, w1, w3
  4044f0:	add	w0, w0, #0x6
  4044f4:	add	w3, w0, w0, lsl #2
  4044f8:	lsl	w3, w3, #2
  4044fc:	add	w3, w3, #0x1
  404500:	and	w3, w3, #0xfff00fff
  404504:	eor	w3, w3, w2
  404508:	sdiv	w0, w3, w1
  40450c:	msub	w0, w0, w1, w3
  404510:	add	w0, w0, #0x6
  404514:	add	w3, w0, w0, lsl #2
  404518:	lsl	w3, w3, #2
  40451c:	add	w3, w3, #0x1
  404520:	and	w3, w3, #0xfff00fff
  404524:	eor	w3, w3, w2
  404528:	sdiv	w0, w3, w1
  40452c:	msub	w0, w0, w1, w3
  404530:	add	w0, w0, #0x6
  404534:	add	w3, w0, w0, lsl #2
  404538:	lsl	w3, w3, #2
  40453c:	add	w3, w3, #0x1
  404540:	and	w3, w3, #0xfff00fff
  404544:	eor	w3, w3, w2
  404548:	sdiv	w0, w3, w1
  40454c:	msub	w0, w0, w1, w3
  404550:	add	w0, w0, #0x6
  404554:	add	w3, w0, w0, lsl #2
  404558:	lsl	w3, w3, #2
  40455c:	add	w3, w3, #0x1
  404560:	and	w3, w3, #0xfff00fff
  404564:	eor	w3, w3, w2
  404568:	sdiv	w0, w3, w1
  40456c:	msub	w0, w0, w1, w3
  404570:	add	w0, w0, #0x6
  404574:	add	w3, w0, w0, lsl #2
  404578:	lsl	w3, w3, #2
  40457c:	add	w3, w3, #0x1
  404580:	and	w3, w3, #0xfff00fff
  404584:	eor	w3, w3, w2
  404588:	sdiv	w0, w3, w1
  40458c:	msub	w0, w0, w1, w3
  404590:	add	w0, w0, #0x6
  404594:	add	w3, w0, w0, lsl #2
  404598:	lsl	w3, w3, #2
  40459c:	add	w3, w3, #0x1
  4045a0:	and	w3, w3, #0xfff00fff
  4045a4:	eor	w3, w3, w2
  4045a8:	sdiv	w0, w3, w1
  4045ac:	msub	w0, w0, w1, w3
  4045b0:	add	w0, w0, #0x6
  4045b4:	add	w3, w0, w0, lsl #2
  4045b8:	lsl	w3, w3, #2
  4045bc:	add	w3, w3, #0x1
  4045c0:	and	w3, w3, #0xfff00fff
  4045c4:	eor	w3, w3, w2
  4045c8:	sdiv	w0, w3, w1
  4045cc:	msub	w0, w0, w1, w3
  4045d0:	add	w0, w0, #0x6
  4045d4:	add	w3, w0, w0, lsl #2
  4045d8:	lsl	w3, w3, #2
  4045dc:	add	w3, w3, #0x1
  4045e0:	and	w3, w3, #0xfff00fff
  4045e4:	eor	w3, w3, w2
  4045e8:	sdiv	w0, w3, w1
  4045ec:	msub	w0, w0, w1, w3
  4045f0:	add	w0, w0, #0x6
  4045f4:	add	w3, w0, w0, lsl #2
  4045f8:	lsl	w3, w3, #2
  4045fc:	add	w3, w3, #0x1
  404600:	and	w3, w3, #0xfff00fff
  404604:	eor	w3, w3, w2
  404608:	sdiv	w0, w3, w1
  40460c:	msub	w0, w0, w1, w3
  404610:	add	w0, w0, #0x6
  404614:	add	w3, w0, w0, lsl #2
  404618:	lsl	w3, w3, #2
  40461c:	add	w3, w3, #0x1
  404620:	and	w3, w3, #0xfff00fff
  404624:	eor	w3, w3, w2
  404628:	sdiv	w0, w3, w1
  40462c:	msub	w0, w0, w1, w3
  404630:	add	w0, w0, #0x6
  404634:	add	w3, w0, w0, lsl #2
  404638:	lsl	w3, w3, #2
  40463c:	add	w3, w3, #0x1
  404640:	and	w3, w3, #0xfff00fff
  404644:	eor	w3, w3, w2
  404648:	sdiv	w0, w3, w1
  40464c:	msub	w0, w0, w1, w3
  404650:	add	w0, w0, #0x6
  404654:	add	w3, w0, w0, lsl #2
  404658:	lsl	w3, w3, #2
  40465c:	add	w3, w3, #0x1
  404660:	and	w3, w3, #0xfff00fff
  404664:	eor	w3, w3, w2
  404668:	sdiv	w0, w3, w1
  40466c:	msub	w0, w0, w1, w3
  404670:	add	w0, w0, #0x6
  404674:	add	w3, w0, w0, lsl #2
  404678:	lsl	w3, w3, #2
  40467c:	add	w3, w3, #0x1
  404680:	and	w3, w3, #0xfff00fff
  404684:	eor	w3, w3, w2
  404688:	sdiv	w0, w3, w1
  40468c:	msub	w0, w0, w1, w3
  404690:	add	w0, w0, #0x6
  404694:	add	w3, w0, w0, lsl #2
  404698:	lsl	w3, w3, #2
  40469c:	add	w3, w3, #0x1
  4046a0:	and	w3, w3, #0xfff00fff
  4046a4:	eor	w3, w3, w2
  4046a8:	sdiv	w0, w3, w1
  4046ac:	msub	w0, w0, w1, w3
  4046b0:	add	w0, w0, #0x6
  4046b4:	add	w3, w0, w0, lsl #2
  4046b8:	lsl	w3, w3, #2
  4046bc:	add	w3, w3, #0x1
  4046c0:	and	w3, w3, #0xfff00fff
  4046c4:	eor	w3, w3, w2
  4046c8:	sdiv	w0, w3, w1
  4046cc:	msub	w0, w0, w1, w3
  4046d0:	add	w0, w0, #0x6
  4046d4:	add	w3, w0, w0, lsl #2
  4046d8:	lsl	w3, w3, #2
  4046dc:	add	w3, w3, #0x1
  4046e0:	and	w3, w3, #0xfff00fff
  4046e4:	eor	w3, w3, w2
  4046e8:	sdiv	w0, w3, w1
  4046ec:	msub	w0, w0, w1, w3
  4046f0:	add	w0, w0, #0x6
  4046f4:	add	w3, w0, w0, lsl #2
  4046f8:	lsl	w3, w3, #2
  4046fc:	add	w3, w3, #0x1
  404700:	and	w3, w3, #0xfff00fff
  404704:	eor	w3, w3, w2
  404708:	sdiv	w0, w3, w1
  40470c:	msub	w0, w0, w1, w3
  404710:	add	w0, w0, #0x6
  404714:	add	w3, w0, w0, lsl #2
  404718:	lsl	w3, w3, #2
  40471c:	add	w3, w3, #0x1
  404720:	and	w3, w3, #0xfff00fff
  404724:	eor	w3, w3, w2
  404728:	sdiv	w0, w3, w1
  40472c:	msub	w0, w0, w1, w3
  404730:	add	w0, w0, #0x6
  404734:	add	w3, w0, w0, lsl #2
  404738:	lsl	w3, w3, #2
  40473c:	add	w3, w3, #0x1
  404740:	and	w3, w3, #0xfff00fff
  404744:	eor	w3, w3, w2
  404748:	sdiv	w0, w3, w1
  40474c:	msub	w0, w0, w1, w3
  404750:	add	w0, w0, #0x6
  404754:	add	w3, w0, w0, lsl #2
  404758:	lsl	w3, w3, #2
  40475c:	add	w3, w3, #0x1
  404760:	and	w3, w3, #0xfff00fff
  404764:	eor	w3, w3, w2
  404768:	sdiv	w0, w3, w1
  40476c:	msub	w0, w0, w1, w3
  404770:	add	w0, w0, #0x6
  404774:	add	w3, w0, w0, lsl #2
  404778:	lsl	w3, w3, #2
  40477c:	add	w3, w3, #0x1
  404780:	and	w3, w3, #0xfff00fff
  404784:	eor	w3, w3, w2
  404788:	sdiv	w0, w3, w1
  40478c:	msub	w0, w0, w1, w3
  404790:	add	w0, w0, #0x6
  404794:	add	w3, w0, w0, lsl #2
  404798:	lsl	w3, w3, #2
  40479c:	add	w3, w3, #0x1
  4047a0:	and	w3, w3, #0xfff00fff
  4047a4:	eor	w3, w3, w2
  4047a8:	sdiv	w0, w3, w1
  4047ac:	msub	w0, w0, w1, w3
  4047b0:	add	w0, w0, #0x6
  4047b4:	add	w3, w0, w0, lsl #2
  4047b8:	lsl	w3, w3, #2
  4047bc:	add	w3, w3, #0x1
  4047c0:	and	w3, w3, #0xfff00fff
  4047c4:	eor	w3, w3, w2
  4047c8:	sdiv	w0, w3, w1
  4047cc:	msub	w0, w0, w1, w3
  4047d0:	add	w0, w0, #0x6
  4047d4:	add	w3, w0, w0, lsl #2
  4047d8:	lsl	w3, w3, #2
  4047dc:	add	w3, w3, #0x1
  4047e0:	and	w3, w3, #0xfff00fff
  4047e4:	eor	w3, w3, w2
  4047e8:	sdiv	w0, w3, w1
  4047ec:	msub	w0, w0, w1, w3
  4047f0:	add	w0, w0, #0x6
  4047f4:	add	w3, w0, w0, lsl #2
  4047f8:	lsl	w3, w3, #2
  4047fc:	add	w3, w3, #0x1
  404800:	and	w3, w3, #0xfff00fff
  404804:	eor	w3, w3, w2
  404808:	sdiv	w0, w3, w1
  40480c:	msub	w0, w0, w1, w3
  404810:	add	w0, w0, #0x6
  404814:	add	w3, w0, w0, lsl #2
  404818:	lsl	w3, w3, #2
  40481c:	add	w3, w3, #0x1
  404820:	and	w3, w3, #0xfff00fff
  404824:	eor	w3, w3, w2
  404828:	sdiv	w0, w3, w1
  40482c:	msub	w0, w0, w1, w3
  404830:	add	w0, w0, #0x6
  404834:	add	w3, w0, w0, lsl #2
  404838:	lsl	w3, w3, #2
  40483c:	add	w3, w3, #0x1
  404840:	and	w3, w3, #0xfff00fff
  404844:	eor	w3, w3, w2
  404848:	sdiv	w0, w3, w1
  40484c:	msub	w0, w0, w1, w3
  404850:	add	w0, w0, #0x6
  404854:	add	w3, w0, w0, lsl #2
  404858:	lsl	w3, w3, #2
  40485c:	add	w3, w3, #0x1
  404860:	and	w3, w3, #0xfff00fff
  404864:	eor	w3, w3, w2
  404868:	sdiv	w0, w3, w1
  40486c:	msub	w0, w0, w1, w3
  404870:	add	w0, w0, #0x6
  404874:	add	w3, w0, w0, lsl #2
  404878:	lsl	w3, w3, #2
  40487c:	add	w3, w3, #0x1
  404880:	and	w3, w3, #0xfff00fff
  404884:	eor	w3, w3, w2
  404888:	sdiv	w0, w3, w1
  40488c:	msub	w0, w0, w1, w3
  404890:	add	w0, w0, #0x6
  404894:	add	w3, w0, w0, lsl #2
  404898:	lsl	w3, w3, #2
  40489c:	add	w3, w3, #0x1
  4048a0:	and	w3, w3, #0xfff00fff
  4048a4:	eor	w3, w3, w2
  4048a8:	sdiv	w0, w3, w1
  4048ac:	msub	w0, w0, w1, w3
  4048b0:	add	w0, w0, #0x6
  4048b4:	add	w3, w0, w0, lsl #2
  4048b8:	lsl	w3, w3, #2
  4048bc:	add	w3, w3, #0x1
  4048c0:	and	w3, w3, #0xfff00fff
  4048c4:	eor	w3, w3, w2
  4048c8:	sdiv	w0, w3, w1
  4048cc:	msub	w0, w0, w1, w3
  4048d0:	add	w0, w0, #0x6
  4048d4:	add	w3, w0, w0, lsl #2
  4048d8:	lsl	w3, w3, #2
  4048dc:	add	w3, w3, #0x1
  4048e0:	and	w3, w3, #0xfff00fff
  4048e4:	eor	w3, w3, w2
  4048e8:	sdiv	w0, w3, w1
  4048ec:	msub	w0, w0, w1, w3
  4048f0:	add	w0, w0, #0x6
  4048f4:	add	w3, w0, w0, lsl #2
  4048f8:	lsl	w3, w3, #2
  4048fc:	add	w3, w3, #0x1
  404900:	and	w3, w3, #0xfff00fff
  404904:	eor	w3, w3, w2
  404908:	sdiv	w0, w3, w1
  40490c:	msub	w0, w0, w1, w3
  404910:	add	w0, w0, #0x6
  404914:	add	w3, w0, w0, lsl #2
  404918:	lsl	w3, w3, #2
  40491c:	add	w3, w3, #0x1
  404920:	and	w3, w3, #0xfff00fff
  404924:	eor	w3, w3, w2
  404928:	sdiv	w0, w3, w1
  40492c:	msub	w0, w0, w1, w3
  404930:	add	w0, w0, #0x6
  404934:	add	w3, w0, w0, lsl #2
  404938:	lsl	w3, w3, #2
  40493c:	add	w3, w3, #0x1
  404940:	and	w3, w3, #0xfff00fff
  404944:	eor	w3, w3, w2
  404948:	sdiv	w0, w3, w1
  40494c:	msub	w0, w0, w1, w3
  404950:	add	w0, w0, #0x6
  404954:	add	w3, w0, w0, lsl #2
  404958:	lsl	w3, w3, #2
  40495c:	add	w3, w3, #0x1
  404960:	and	w3, w3, #0xfff00fff
  404964:	eor	w3, w3, w2
  404968:	sdiv	w0, w3, w1
  40496c:	msub	w0, w0, w1, w3
  404970:	add	w0, w0, #0x6
  404974:	add	w3, w0, w0, lsl #2
  404978:	lsl	w3, w3, #2
  40497c:	add	w3, w3, #0x1
  404980:	and	w3, w3, #0xfff00fff
  404984:	eor	w3, w3, w2
  404988:	sdiv	w0, w3, w1
  40498c:	msub	w0, w0, w1, w3
  404990:	add	w0, w0, #0x6
  404994:	add	w3, w0, w0, lsl #2
  404998:	lsl	w3, w3, #2
  40499c:	add	w3, w3, #0x1
  4049a0:	and	w3, w3, #0xfff00fff
  4049a4:	eor	w3, w3, w2
  4049a8:	sdiv	w0, w3, w1
  4049ac:	msub	w0, w0, w1, w3
  4049b0:	add	w0, w0, #0x6
  4049b4:	add	w3, w0, w0, lsl #2
  4049b8:	lsl	w3, w3, #2
  4049bc:	add	w3, w3, #0x1
  4049c0:	and	w3, w3, #0xfff00fff
  4049c4:	eor	w3, w3, w2
  4049c8:	sdiv	w0, w3, w1
  4049cc:	msub	w0, w0, w1, w3
  4049d0:	add	w0, w0, #0x6
  4049d4:	add	w3, w0, w0, lsl #2
  4049d8:	lsl	w3, w3, #2
  4049dc:	add	w3, w3, #0x1
  4049e0:	and	w3, w3, #0xfff00fff
  4049e4:	eor	w3, w3, w2
  4049e8:	sdiv	w0, w3, w1
  4049ec:	msub	w0, w0, w1, w3
  4049f0:	add	w0, w0, #0x6
  4049f4:	add	w3, w0, w0, lsl #2
  4049f8:	lsl	w3, w3, #2
  4049fc:	add	w3, w3, #0x1
  404a00:	and	w3, w3, #0xfff00fff
  404a04:	eor	w3, w3, w2
  404a08:	sdiv	w0, w3, w1
  404a0c:	msub	w0, w0, w1, w3
  404a10:	add	w0, w0, #0x6
  404a14:	add	w3, w0, w0, lsl #2
  404a18:	lsl	w3, w3, #2
  404a1c:	add	w3, w3, #0x1
  404a20:	and	w3, w3, #0xfff00fff
  404a24:	eor	w3, w3, w2
  404a28:	sdiv	w0, w3, w1
  404a2c:	msub	w0, w0, w1, w3
  404a30:	add	w0, w0, #0x6
  404a34:	add	w3, w0, w0, lsl #2
  404a38:	lsl	w3, w3, #2
  404a3c:	add	w3, w3, #0x1
  404a40:	and	w3, w3, #0xfff00fff
  404a44:	eor	w3, w3, w2
  404a48:	sdiv	w0, w3, w1
  404a4c:	msub	w0, w0, w1, w3
  404a50:	add	w0, w0, #0x6
  404a54:	add	w3, w0, w0, lsl #2
  404a58:	lsl	w3, w3, #2
  404a5c:	add	w3, w3, #0x1
  404a60:	and	w3, w3, #0xfff00fff
  404a64:	eor	w3, w3, w2
  404a68:	sdiv	w0, w3, w1
  404a6c:	msub	w0, w0, w1, w3
  404a70:	add	w0, w0, #0x6
  404a74:	add	w3, w0, w0, lsl #2
  404a78:	lsl	w3, w3, #2
  404a7c:	add	w3, w3, #0x1
  404a80:	and	w3, w3, #0xfff00fff
  404a84:	eor	w3, w3, w2
  404a88:	sdiv	w0, w3, w1
  404a8c:	msub	w0, w0, w1, w3
  404a90:	add	w0, w0, #0x6
  404a94:	add	w3, w0, w0, lsl #2
  404a98:	lsl	w3, w3, #2
  404a9c:	add	w3, w3, #0x1
  404aa0:	and	w3, w3, #0xfff00fff
  404aa4:	eor	w3, w3, w2
  404aa8:	sdiv	w0, w3, w1
  404aac:	msub	w0, w0, w1, w3
  404ab0:	add	w0, w0, #0x6
  404ab4:	add	w3, w0, w0, lsl #2
  404ab8:	lsl	w3, w3, #2
  404abc:	add	w3, w3, #0x1
  404ac0:	and	w3, w3, #0xfff00fff
  404ac4:	eor	w3, w3, w2
  404ac8:	sdiv	w0, w3, w1
  404acc:	msub	w0, w0, w1, w3
  404ad0:	add	w0, w0, #0x6
  404ad4:	add	w3, w0, w0, lsl #2
  404ad8:	lsl	w3, w3, #2
  404adc:	add	w3, w3, #0x1
  404ae0:	and	w3, w3, #0xfff00fff
  404ae4:	eor	w3, w3, w2
  404ae8:	sdiv	w0, w3, w1
  404aec:	msub	w0, w0, w1, w3
  404af0:	add	w0, w0, #0x6
  404af4:	add	w3, w0, w0, lsl #2
  404af8:	lsl	w3, w3, #2
  404afc:	add	w3, w3, #0x1
  404b00:	and	w3, w3, #0xfff00fff
  404b04:	eor	w3, w3, w2
  404b08:	sdiv	w0, w3, w1
  404b0c:	msub	w0, w0, w1, w3
  404b10:	add	w0, w0, #0x6
  404b14:	add	w3, w0, w0, lsl #2
  404b18:	lsl	w3, w3, #2
  404b1c:	add	w3, w3, #0x1
  404b20:	and	w3, w3, #0xfff00fff
  404b24:	eor	w3, w3, w2
  404b28:	sdiv	w0, w3, w1
  404b2c:	msub	w0, w0, w1, w3
  404b30:	add	w0, w0, #0x6
  404b34:	add	w3, w0, w0, lsl #2
  404b38:	lsl	w3, w3, #2
  404b3c:	add	w3, w3, #0x1
  404b40:	and	w3, w3, #0xfff00fff
  404b44:	eor	w3, w3, w2
  404b48:	sdiv	w0, w3, w1
  404b4c:	msub	w0, w0, w1, w3
  404b50:	add	w0, w0, #0x6
  404b54:	add	w3, w0, w0, lsl #2
  404b58:	lsl	w3, w3, #2
  404b5c:	add	w3, w3, #0x1
  404b60:	and	w3, w3, #0xfff00fff
  404b64:	eor	w3, w3, w2
  404b68:	sdiv	w0, w3, w1
  404b6c:	msub	w0, w0, w1, w3
  404b70:	add	w0, w0, #0x6
  404b74:	add	w3, w0, w0, lsl #2
  404b78:	lsl	w3, w3, #2
  404b7c:	add	w3, w3, #0x1
  404b80:	and	w3, w3, #0xfff00fff
  404b84:	eor	w3, w3, w2
  404b88:	sdiv	w0, w3, w1
  404b8c:	msub	w0, w0, w1, w3
  404b90:	add	w0, w0, #0x6
  404b94:	add	w3, w0, w0, lsl #2
  404b98:	lsl	w3, w3, #2
  404b9c:	add	w3, w3, #0x1
  404ba0:	and	w3, w3, #0xfff00fff
  404ba4:	eor	w3, w3, w2
  404ba8:	sdiv	w0, w3, w1
  404bac:	msub	w0, w0, w1, w3
  404bb0:	add	w0, w0, #0x6
  404bb4:	add	w3, w0, w0, lsl #2
  404bb8:	lsl	w3, w3, #2
  404bbc:	add	w3, w3, #0x1
  404bc0:	and	w3, w3, #0xfff00fff
  404bc4:	eor	w3, w3, w2
  404bc8:	sdiv	w0, w3, w1
  404bcc:	msub	w0, w0, w1, w3
  404bd0:	add	w0, w0, #0x6
  404bd4:	add	w3, w0, w0, lsl #2
  404bd8:	lsl	w3, w3, #2
  404bdc:	add	w3, w3, #0x1
  404be0:	and	w3, w3, #0xfff00fff
  404be4:	eor	w3, w3, w2
  404be8:	sdiv	w0, w3, w1
  404bec:	msub	w0, w0, w1, w3
  404bf0:	add	w0, w0, #0x6
  404bf4:	add	w3, w0, w0, lsl #2
  404bf8:	lsl	w3, w3, #2
  404bfc:	add	w3, w3, #0x1
  404c00:	and	w3, w3, #0xfff00fff
  404c04:	eor	w3, w3, w2
  404c08:	sdiv	w0, w3, w1
  404c0c:	msub	w0, w0, w1, w3
  404c10:	add	w0, w0, #0x6
  404c14:	add	w3, w0, w0, lsl #2
  404c18:	lsl	w3, w3, #2
  404c1c:	add	w3, w3, #0x1
  404c20:	and	w3, w3, #0xfff00fff
  404c24:	eor	w3, w3, w2
  404c28:	sdiv	w0, w3, w1
  404c2c:	msub	w0, w0, w1, w3
  404c30:	add	w0, w0, #0x6
  404c34:	add	w3, w0, w0, lsl #2
  404c38:	lsl	w3, w3, #2
  404c3c:	add	w3, w3, #0x1
  404c40:	and	w3, w3, #0xfff00fff
  404c44:	eor	w3, w3, w2
  404c48:	sdiv	w0, w3, w1
  404c4c:	msub	w0, w0, w1, w3
  404c50:	add	w0, w0, #0x6
  404c54:	add	w3, w0, w0, lsl #2
  404c58:	lsl	w3, w3, #2
  404c5c:	add	w3, w3, #0x1
  404c60:	and	w3, w3, #0xfff00fff
  404c64:	eor	w3, w3, w2
  404c68:	sdiv	w0, w3, w1
  404c6c:	msub	w0, w0, w1, w3
  404c70:	add	w0, w0, #0x6
  404c74:	add	w3, w0, w0, lsl #2
  404c78:	lsl	w3, w3, #2
  404c7c:	add	w3, w3, #0x1
  404c80:	and	w3, w3, #0xfff00fff
  404c84:	eor	w3, w3, w2
  404c88:	sdiv	w0, w3, w1
  404c8c:	msub	w0, w0, w1, w3
  404c90:	add	w0, w0, #0x6
  404c94:	add	w3, w0, w0, lsl #2
  404c98:	lsl	w3, w3, #2
  404c9c:	add	w3, w3, #0x1
  404ca0:	and	w3, w3, #0xfff00fff
  404ca4:	eor	w3, w3, w2
  404ca8:	sdiv	w0, w3, w1
  404cac:	msub	w0, w0, w1, w3
  404cb0:	add	w0, w0, #0x6
  404cb4:	add	w3, w0, w0, lsl #2
  404cb8:	lsl	w3, w3, #2
  404cbc:	add	w3, w3, #0x1
  404cc0:	and	w3, w3, #0xfff00fff
  404cc4:	eor	w3, w3, w2
  404cc8:	sdiv	w0, w3, w1
  404ccc:	msub	w0, w0, w1, w3
  404cd0:	add	w0, w0, #0x6
  404cd4:	add	w3, w0, w0, lsl #2
  404cd8:	lsl	w3, w3, #2
  404cdc:	add	w3, w3, #0x1
  404ce0:	and	w3, w3, #0xfff00fff
  404ce4:	eor	w3, w3, w2
  404ce8:	sdiv	w0, w3, w1
  404cec:	msub	w0, w0, w1, w3
  404cf0:	add	w0, w0, #0x6
  404cf4:	add	w3, w0, w0, lsl #2
  404cf8:	lsl	w3, w3, #2
  404cfc:	add	w3, w3, #0x1
  404d00:	and	w3, w3, #0xfff00fff
  404d04:	eor	w3, w3, w2
  404d08:	sdiv	w0, w3, w1
  404d0c:	msub	w0, w0, w1, w3
  404d10:	add	w0, w0, #0x6
  404d14:	add	w3, w0, w0, lsl #2
  404d18:	lsl	w3, w3, #2
  404d1c:	add	w3, w3, #0x1
  404d20:	and	w3, w3, #0xfff00fff
  404d24:	eor	w3, w3, w2
  404d28:	sdiv	w0, w3, w1
  404d2c:	msub	w0, w0, w1, w3
  404d30:	add	w0, w0, #0x6
  404d34:	add	w3, w0, w0, lsl #2
  404d38:	lsl	w3, w3, #2
  404d3c:	add	w3, w3, #0x1
  404d40:	and	w3, w3, #0xfff00fff
  404d44:	eor	w3, w3, w2
  404d48:	sdiv	w0, w3, w1
  404d4c:	msub	w0, w0, w1, w3
  404d50:	add	w0, w0, #0x6
  404d54:	add	w3, w0, w0, lsl #2
  404d58:	lsl	w3, w3, #2
  404d5c:	add	w3, w3, #0x1
  404d60:	and	w3, w3, #0xfff00fff
  404d64:	eor	w3, w3, w2
  404d68:	sdiv	w0, w3, w1
  404d6c:	msub	w0, w0, w1, w3
  404d70:	add	w0, w0, #0x6
  404d74:	add	w3, w0, w0, lsl #2
  404d78:	lsl	w3, w3, #2
  404d7c:	add	w3, w3, #0x1
  404d80:	and	w3, w3, #0xfff00fff
  404d84:	eor	w3, w3, w2
  404d88:	sdiv	w0, w3, w1
  404d8c:	msub	w0, w0, w1, w3
  404d90:	add	w0, w0, #0x6
  404d94:	add	w3, w0, w0, lsl #2
  404d98:	lsl	w3, w3, #2
  404d9c:	add	w3, w3, #0x1
  404da0:	and	w3, w3, #0xfff00fff
  404da4:	eor	w3, w3, w2
  404da8:	sdiv	w0, w3, w1
  404dac:	msub	w0, w0, w1, w3
  404db0:	add	w0, w0, #0x6
  404db4:	add	w3, w0, w0, lsl #2
  404db8:	lsl	w3, w3, #2
  404dbc:	add	w3, w3, #0x1
  404dc0:	and	w3, w3, #0xfff00fff
  404dc4:	eor	w3, w3, w2
  404dc8:	sdiv	w0, w3, w1
  404dcc:	msub	w0, w0, w1, w3
  404dd0:	add	w0, w0, #0x6
  404dd4:	add	w3, w0, w0, lsl #2
  404dd8:	lsl	w3, w3, #2
  404ddc:	add	w3, w3, #0x1
  404de0:	and	w3, w3, #0xfff00fff
  404de4:	eor	w3, w3, w2
  404de8:	sdiv	w0, w3, w1
  404dec:	msub	w0, w0, w1, w3
  404df0:	add	w0, w0, #0x6
  404df4:	add	w3, w0, w0, lsl #2
  404df8:	lsl	w3, w3, #2
  404dfc:	add	w3, w3, #0x1
  404e00:	and	w3, w3, #0xfff00fff
  404e04:	eor	w3, w3, w2
  404e08:	sdiv	w0, w3, w1
  404e0c:	msub	w0, w0, w1, w3
  404e10:	add	w0, w0, #0x6
  404e14:	add	w3, w0, w0, lsl #2
  404e18:	lsl	w3, w3, #2
  404e1c:	add	w3, w3, #0x1
  404e20:	and	w3, w3, #0xfff00fff
  404e24:	eor	w3, w3, w2
  404e28:	sdiv	w0, w3, w1
  404e2c:	msub	w0, w0, w1, w3
  404e30:	add	w0, w0, #0x6
  404e34:	add	w3, w0, w0, lsl #2
  404e38:	lsl	w3, w3, #2
  404e3c:	add	w3, w3, #0x1
  404e40:	and	w3, w3, #0xfff00fff
  404e44:	eor	w3, w3, w2
  404e48:	sdiv	w0, w3, w1
  404e4c:	msub	w0, w0, w1, w3
  404e50:	add	w0, w0, #0x6
  404e54:	add	w3, w0, w0, lsl #2
  404e58:	lsl	w3, w3, #2
  404e5c:	add	w3, w3, #0x1
  404e60:	and	w3, w3, #0xfff00fff
  404e64:	eor	w3, w3, w2
  404e68:	sdiv	w0, w3, w1
  404e6c:	msub	w0, w0, w1, w3
  404e70:	add	w0, w0, #0x6
  404e74:	add	w3, w0, w0, lsl #2
  404e78:	lsl	w3, w3, #2
  404e7c:	add	w3, w3, #0x1
  404e80:	and	w3, w3, #0xfff00fff
  404e84:	eor	w3, w3, w2
  404e88:	sdiv	w0, w3, w1
  404e8c:	msub	w0, w0, w1, w3
  404e90:	add	w0, w0, #0x6
  404e94:	add	w3, w0, w0, lsl #2
  404e98:	lsl	w3, w3, #2
  404e9c:	add	w3, w3, #0x1
  404ea0:	and	w3, w3, #0xfff00fff
  404ea4:	eor	w3, w3, w2
  404ea8:	sdiv	w0, w3, w1
  404eac:	msub	w0, w0, w1, w3
  404eb0:	add	w0, w0, #0x6
  404eb4:	add	w3, w0, w0, lsl #2
  404eb8:	lsl	w3, w3, #2
  404ebc:	add	w3, w3, #0x1
  404ec0:	and	w3, w3, #0xfff00fff
  404ec4:	eor	w3, w3, w2
  404ec8:	sdiv	w0, w3, w1
  404ecc:	msub	w0, w0, w1, w3
  404ed0:	add	w0, w0, #0x6
  404ed4:	add	w3, w0, w0, lsl #2
  404ed8:	lsl	w3, w3, #2
  404edc:	add	w3, w3, #0x1
  404ee0:	and	w3, w3, #0xfff00fff
  404ee4:	eor	w3, w3, w2
  404ee8:	sdiv	w0, w3, w1
  404eec:	msub	w0, w0, w1, w3
  404ef0:	add	w0, w0, #0x6
  404ef4:	add	w3, w0, w0, lsl #2
  404ef8:	lsl	w3, w3, #2
  404efc:	add	w3, w3, #0x1
  404f00:	and	w3, w3, #0xfff00fff
  404f04:	eor	w3, w3, w2
  404f08:	sdiv	w0, w3, w1
  404f0c:	msub	w0, w0, w1, w3
  404f10:	add	w0, w0, #0x6
  404f14:	add	w3, w0, w0, lsl #2
  404f18:	lsl	w3, w3, #2
  404f1c:	add	w3, w3, #0x1
  404f20:	and	w3, w3, #0xfff00fff
  404f24:	eor	w3, w3, w2
  404f28:	sdiv	w0, w3, w1
  404f2c:	msub	w0, w0, w1, w3
  404f30:	add	w0, w0, #0x6
  404f34:	add	w3, w0, w0, lsl #2
  404f38:	lsl	w3, w3, #2
  404f3c:	add	w3, w3, #0x1
  404f40:	and	w3, w3, #0xfff00fff
  404f44:	eor	w3, w3, w2
  404f48:	sdiv	w0, w3, w1
  404f4c:	msub	w0, w0, w1, w3
  404f50:	add	w0, w0, #0x6
  404f54:	add	w3, w0, w0, lsl #2
  404f58:	lsl	w3, w3, #2
  404f5c:	add	w3, w3, #0x1
  404f60:	and	w3, w3, #0xfff00fff
  404f64:	eor	w3, w3, w2
  404f68:	sdiv	w0, w3, w1
  404f6c:	msub	w0, w0, w1, w3
  404f70:	add	w0, w0, #0x6
  404f74:	add	w3, w0, w0, lsl #2
  404f78:	lsl	w3, w3, #2
  404f7c:	add	w3, w3, #0x1
  404f80:	and	w3, w3, #0xfff00fff
  404f84:	eor	w3, w3, w2
  404f88:	sdiv	w0, w3, w1
  404f8c:	msub	w0, w0, w1, w3
  404f90:	add	w0, w0, #0x6
  404f94:	add	w3, w0, w0, lsl #2
  404f98:	lsl	w3, w3, #2
  404f9c:	add	w3, w3, #0x1
  404fa0:	and	w3, w3, #0xfff00fff
  404fa4:	eor	w3, w3, w2
  404fa8:	sdiv	w0, w3, w1
  404fac:	msub	w0, w0, w1, w3
  404fb0:	add	w0, w0, #0x6
  404fb4:	add	w3, w0, w0, lsl #2
  404fb8:	lsl	w3, w3, #2
  404fbc:	add	w3, w3, #0x1
  404fc0:	and	w3, w3, #0xfff00fff
  404fc4:	eor	w3, w3, w2
  404fc8:	sdiv	w0, w3, w1
  404fcc:	msub	w0, w0, w1, w3
  404fd0:	add	w0, w0, #0x6
  404fd4:	add	w3, w0, w0, lsl #2
  404fd8:	lsl	w3, w3, #2
  404fdc:	add	w3, w3, #0x1
  404fe0:	and	w3, w3, #0xfff00fff
  404fe4:	eor	w3, w3, w2
  404fe8:	sdiv	w0, w3, w1
  404fec:	msub	w0, w0, w1, w3
  404ff0:	add	w0, w0, #0x6
  404ff4:	add	w3, w0, w0, lsl #2
  404ff8:	lsl	w3, w3, #2
  404ffc:	add	w3, w3, #0x1
  405000:	and	w3, w3, #0xfff00fff
  405004:	eor	w3, w3, w2
  405008:	sdiv	w0, w3, w1
  40500c:	msub	w0, w0, w1, w3
  405010:	add	w0, w0, #0x6
  405014:	add	w3, w0, w0, lsl #2
  405018:	lsl	w3, w3, #2
  40501c:	add	w3, w3, #0x1
  405020:	and	w3, w3, #0xfff00fff
  405024:	eor	w3, w3, w2
  405028:	sdiv	w0, w3, w1
  40502c:	msub	w0, w0, w1, w3
  405030:	add	w0, w0, #0x6
  405034:	add	w3, w0, w0, lsl #2
  405038:	lsl	w3, w3, #2
  40503c:	add	w3, w3, #0x1
  405040:	and	w3, w3, #0xfff00fff
  405044:	eor	w3, w3, w2
  405048:	sdiv	w0, w3, w1
  40504c:	msub	w0, w0, w1, w3
  405050:	add	w0, w0, #0x6
  405054:	add	w3, w0, w0, lsl #2
  405058:	lsl	w3, w3, #2
  40505c:	add	w3, w3, #0x1
  405060:	and	w3, w3, #0xfff00fff
  405064:	eor	w3, w3, w2
  405068:	sdiv	w0, w3, w1
  40506c:	msub	w0, w0, w1, w3
  405070:	add	w0, w0, #0x6
  405074:	add	w3, w0, w0, lsl #2
  405078:	lsl	w3, w3, #2
  40507c:	add	w3, w3, #0x1
  405080:	and	w3, w3, #0xfff00fff
  405084:	eor	w3, w3, w2
  405088:	sdiv	w0, w3, w1
  40508c:	msub	w0, w0, w1, w3
  405090:	add	w0, w0, #0x6
  405094:	add	w3, w0, w0, lsl #2
  405098:	lsl	w3, w3, #2
  40509c:	add	w3, w3, #0x1
  4050a0:	and	w3, w3, #0xfff00fff
  4050a4:	eor	w3, w3, w2
  4050a8:	sdiv	w0, w3, w1
  4050ac:	msub	w0, w0, w1, w3
  4050b0:	add	w0, w0, #0x6
  4050b4:	add	w3, w0, w0, lsl #2
  4050b8:	lsl	w3, w3, #2
  4050bc:	add	w3, w3, #0x1
  4050c0:	and	w3, w3, #0xfff00fff
  4050c4:	eor	w3, w3, w2
  4050c8:	sdiv	w0, w3, w1
  4050cc:	msub	w0, w0, w1, w3
  4050d0:	add	w0, w0, #0x6
  4050d4:	add	w3, w0, w0, lsl #2
  4050d8:	lsl	w3, w3, #2
  4050dc:	add	w3, w3, #0x1
  4050e0:	and	w3, w3, #0xfff00fff
  4050e4:	eor	w3, w3, w2
  4050e8:	sdiv	w0, w3, w1
  4050ec:	msub	w0, w0, w1, w3
  4050f0:	add	w0, w0, #0x6
  4050f4:	add	w3, w0, w0, lsl #2
  4050f8:	lsl	w3, w3, #2
  4050fc:	add	w3, w3, #0x1
  405100:	and	w3, w3, #0xfff00fff
  405104:	eor	w3, w3, w2
  405108:	sdiv	w0, w3, w1
  40510c:	msub	w0, w0, w1, w3
  405110:	add	w0, w0, #0x6
  405114:	add	w3, w0, w0, lsl #2
  405118:	lsl	w3, w3, #2
  40511c:	add	w3, w3, #0x1
  405120:	and	w3, w3, #0xfff00fff
  405124:	eor	w3, w3, w2
  405128:	sdiv	w0, w3, w1
  40512c:	msub	w0, w0, w1, w3
  405130:	add	w0, w0, #0x6
  405134:	add	w3, w0, w0, lsl #2
  405138:	lsl	w3, w3, #2
  40513c:	add	w3, w3, #0x1
  405140:	and	w3, w3, #0xfff00fff
  405144:	eor	w3, w3, w2
  405148:	sdiv	w0, w3, w1
  40514c:	msub	w0, w0, w1, w3
  405150:	add	w0, w0, #0x6
  405154:	add	w3, w0, w0, lsl #2
  405158:	lsl	w3, w3, #2
  40515c:	add	w3, w3, #0x1
  405160:	and	w3, w3, #0xfff00fff
  405164:	eor	w3, w3, w2
  405168:	sdiv	w0, w3, w1
  40516c:	msub	w0, w0, w1, w3
  405170:	add	w0, w0, #0x6
  405174:	add	w3, w0, w0, lsl #2
  405178:	lsl	w3, w3, #2
  40517c:	add	w3, w3, #0x1
  405180:	and	w3, w3, #0xfff00fff
  405184:	eor	w3, w3, w2
  405188:	sdiv	w0, w3, w1
  40518c:	msub	w0, w0, w1, w3
  405190:	add	w0, w0, #0x6
  405194:	add	w3, w0, w0, lsl #2
  405198:	lsl	w3, w3, #2
  40519c:	add	w3, w3, #0x1
  4051a0:	and	w3, w3, #0xfff00fff
  4051a4:	eor	w3, w3, w2
  4051a8:	sdiv	w0, w3, w1
  4051ac:	msub	w0, w0, w1, w3
  4051b0:	add	w0, w0, #0x6
  4051b4:	add	w3, w0, w0, lsl #2
  4051b8:	lsl	w3, w3, #2
  4051bc:	add	w3, w3, #0x1
  4051c0:	and	w3, w3, #0xfff00fff
  4051c4:	eor	w3, w3, w2
  4051c8:	sdiv	w0, w3, w1
  4051cc:	msub	w0, w0, w1, w3
  4051d0:	add	w0, w0, #0x6
  4051d4:	add	w3, w0, w0, lsl #2
  4051d8:	lsl	w3, w3, #2
  4051dc:	add	w3, w3, #0x1
  4051e0:	and	w3, w3, #0xfff00fff
  4051e4:	eor	w3, w3, w2
  4051e8:	sdiv	w0, w3, w1
  4051ec:	msub	w0, w0, w1, w3
  4051f0:	add	w0, w0, #0x6
  4051f4:	add	w3, w0, w0, lsl #2
  4051f8:	lsl	w3, w3, #2
  4051fc:	add	w3, w3, #0x1
  405200:	and	w3, w3, #0xfff00fff
  405204:	eor	w3, w3, w2
  405208:	sdiv	w0, w3, w1
  40520c:	msub	w0, w0, w1, w3
  405210:	add	w0, w0, #0x6
  405214:	add	w3, w0, w0, lsl #2
  405218:	lsl	w3, w3, #2
  40521c:	add	w3, w3, #0x1
  405220:	and	w3, w3, #0xfff00fff
  405224:	eor	w3, w3, w2
  405228:	sdiv	w0, w3, w1
  40522c:	msub	w0, w0, w1, w3
  405230:	add	w0, w0, #0x6
  405234:	add	w3, w0, w0, lsl #2
  405238:	lsl	w3, w3, #2
  40523c:	add	w3, w3, #0x1
  405240:	and	w3, w3, #0xfff00fff
  405244:	eor	w3, w3, w2
  405248:	sdiv	w0, w3, w1
  40524c:	msub	w0, w0, w1, w3
  405250:	add	w0, w0, #0x6
  405254:	add	w3, w0, w0, lsl #2
  405258:	lsl	w3, w3, #2
  40525c:	add	w3, w3, #0x1
  405260:	and	w3, w3, #0xfff00fff
  405264:	eor	w3, w3, w2
  405268:	sdiv	w0, w3, w1
  40526c:	msub	w0, w0, w1, w3
  405270:	add	w0, w0, #0x6
  405274:	add	w3, w0, w0, lsl #2
  405278:	lsl	w3, w3, #2
  40527c:	add	w3, w3, #0x1
  405280:	and	w3, w3, #0xfff00fff
  405284:	eor	w3, w3, w2
  405288:	sdiv	w0, w3, w1
  40528c:	msub	w0, w0, w1, w3
  405290:	add	w0, w0, #0x6
  405294:	add	w3, w0, w0, lsl #2
  405298:	lsl	w3, w3, #2
  40529c:	add	w3, w3, #0x1
  4052a0:	and	w3, w3, #0xfff00fff
  4052a4:	eor	w3, w3, w2
  4052a8:	sdiv	w0, w3, w1
  4052ac:	msub	w0, w0, w1, w3
  4052b0:	add	w0, w0, #0x6
  4052b4:	add	w3, w0, w0, lsl #2
  4052b8:	lsl	w3, w3, #2
  4052bc:	add	w3, w3, #0x1
  4052c0:	and	w3, w3, #0xfff00fff
  4052c4:	eor	w3, w3, w2
  4052c8:	sdiv	w0, w3, w1
  4052cc:	msub	w0, w0, w1, w3
  4052d0:	add	w0, w0, #0x6
  4052d4:	add	w3, w0, w0, lsl #2
  4052d8:	lsl	w3, w3, #2
  4052dc:	add	w3, w3, #0x1
  4052e0:	and	w3, w3, #0xfff00fff
  4052e4:	eor	w3, w3, w2
  4052e8:	sdiv	w0, w3, w1
  4052ec:	msub	w0, w0, w1, w3
  4052f0:	add	w0, w0, #0x6
  4052f4:	add	w3, w0, w0, lsl #2
  4052f8:	lsl	w3, w3, #2
  4052fc:	add	w3, w3, #0x1
  405300:	and	w3, w3, #0xfff00fff
  405304:	eor	w3, w3, w2
  405308:	sdiv	w0, w3, w1
  40530c:	msub	w0, w0, w1, w3
  405310:	add	w0, w0, #0x6
  405314:	add	w3, w0, w0, lsl #2
  405318:	lsl	w3, w3, #2
  40531c:	add	w3, w3, #0x1
  405320:	and	w3, w3, #0xfff00fff
  405324:	eor	w3, w3, w2
  405328:	sdiv	w0, w3, w1
  40532c:	msub	w0, w0, w1, w3
  405330:	add	w0, w0, #0x6
  405334:	add	w3, w0, w0, lsl #2
  405338:	lsl	w3, w3, #2
  40533c:	add	w3, w3, #0x1
  405340:	and	w3, w3, #0xfff00fff
  405344:	eor	w3, w3, w2
  405348:	sdiv	w0, w3, w1
  40534c:	msub	w0, w0, w1, w3
  405350:	add	w0, w0, #0x6
  405354:	add	w3, w0, w0, lsl #2
  405358:	lsl	w3, w3, #2
  40535c:	add	w3, w3, #0x1
  405360:	and	w3, w3, #0xfff00fff
  405364:	eor	w3, w3, w2
  405368:	sdiv	w0, w3, w1
  40536c:	msub	w0, w0, w1, w3
  405370:	add	w0, w0, #0x6
  405374:	add	w3, w0, w0, lsl #2
  405378:	lsl	w3, w3, #2
  40537c:	add	w3, w3, #0x1
  405380:	and	w3, w3, #0xfff00fff
  405384:	eor	w3, w3, w2
  405388:	sdiv	w0, w3, w1
  40538c:	msub	w0, w0, w1, w3
  405390:	add	w0, w0, #0x6
  405394:	add	w3, w0, w0, lsl #2
  405398:	lsl	w3, w3, #2
  40539c:	add	w3, w3, #0x1
  4053a0:	and	w3, w3, #0xfff00fff
  4053a4:	eor	w3, w3, w2
  4053a8:	sdiv	w0, w3, w1
  4053ac:	msub	w0, w0, w1, w3
  4053b0:	add	w0, w0, #0x6
  4053b4:	add	w3, w0, w0, lsl #2
  4053b8:	lsl	w3, w3, #2
  4053bc:	add	w3, w3, #0x1
  4053c0:	and	w3, w3, #0xfff00fff
  4053c4:	eor	w3, w3, w2
  4053c8:	sdiv	w0, w3, w1
  4053cc:	msub	w0, w0, w1, w3
  4053d0:	add	w0, w0, #0x6
  4053d4:	add	w3, w0, w0, lsl #2
  4053d8:	lsl	w3, w3, #2
  4053dc:	add	w3, w3, #0x1
  4053e0:	and	w3, w3, #0xfff00fff
  4053e4:	eor	w3, w3, w2
  4053e8:	sdiv	w0, w3, w1
  4053ec:	msub	w0, w0, w1, w3
  4053f0:	add	w0, w0, #0x6
  4053f4:	add	w3, w0, w0, lsl #2
  4053f8:	lsl	w3, w3, #2
  4053fc:	add	w3, w3, #0x1
  405400:	and	w3, w3, #0xfff00fff
  405404:	eor	w3, w3, w2
  405408:	sdiv	w0, w3, w1
  40540c:	msub	w0, w0, w1, w3
  405410:	add	w0, w0, #0x6
  405414:	add	w3, w0, w0, lsl #2
  405418:	lsl	w3, w3, #2
  40541c:	add	w3, w3, #0x1
  405420:	and	w3, w3, #0xfff00fff
  405424:	eor	w3, w3, w2
  405428:	sdiv	w0, w3, w1
  40542c:	msub	w0, w0, w1, w3
  405430:	add	w0, w0, #0x6
  405434:	add	w3, w0, w0, lsl #2
  405438:	lsl	w3, w3, #2
  40543c:	add	w3, w3, #0x1
  405440:	and	w3, w3, #0xfff00fff
  405444:	eor	w3, w3, w2
  405448:	sdiv	w0, w3, w1
  40544c:	msub	w0, w0, w1, w3
  405450:	add	w0, w0, #0x6
  405454:	add	w3, w0, w0, lsl #2
  405458:	lsl	w3, w3, #2
  40545c:	add	w3, w3, #0x1
  405460:	and	w3, w3, #0xfff00fff
  405464:	eor	w3, w3, w2
  405468:	sdiv	w0, w3, w1
  40546c:	msub	w0, w0, w1, w3
  405470:	add	w0, w0, #0x6
  405474:	add	w3, w0, w0, lsl #2
  405478:	lsl	w3, w3, #2
  40547c:	add	w3, w3, #0x1
  405480:	and	w3, w3, #0xfff00fff
  405484:	eor	w3, w3, w2
  405488:	sdiv	w0, w3, w1
  40548c:	msub	w0, w0, w1, w3
  405490:	add	w0, w0, #0x6
  405494:	add	w3, w0, w0, lsl #2
  405498:	lsl	w3, w3, #2
  40549c:	add	w3, w3, #0x1
  4054a0:	and	w3, w3, #0xfff00fff
  4054a4:	eor	w3, w3, w2
  4054a8:	sdiv	w0, w3, w1
  4054ac:	msub	w0, w0, w1, w3
  4054b0:	add	w0, w0, #0x6
  4054b4:	add	w3, w0, w0, lsl #2
  4054b8:	lsl	w3, w3, #2
  4054bc:	add	w3, w3, #0x1
  4054c0:	and	w3, w3, #0xfff00fff
  4054c4:	eor	w3, w3, w2
  4054c8:	sdiv	w0, w3, w1
  4054cc:	msub	w0, w0, w1, w3
  4054d0:	add	w0, w0, #0x6
  4054d4:	add	w3, w0, w0, lsl #2
  4054d8:	lsl	w3, w3, #2
  4054dc:	add	w3, w3, #0x1
  4054e0:	and	w3, w3, #0xfff00fff
  4054e4:	eor	w3, w3, w2
  4054e8:	sdiv	w0, w3, w1
  4054ec:	msub	w0, w0, w1, w3
  4054f0:	add	w0, w0, #0x6
  4054f4:	add	w3, w0, w0, lsl #2
  4054f8:	lsl	w3, w3, #2
  4054fc:	add	w3, w3, #0x1
  405500:	and	w3, w3, #0xfff00fff
  405504:	eor	w3, w3, w2
  405508:	sdiv	w0, w3, w1
  40550c:	msub	w0, w0, w1, w3
  405510:	add	w0, w0, #0x6
  405514:	add	w3, w0, w0, lsl #2
  405518:	lsl	w3, w3, #2
  40551c:	add	w3, w3, #0x1
  405520:	and	w3, w3, #0xfff00fff
  405524:	eor	w3, w3, w2
  405528:	sdiv	w0, w3, w1
  40552c:	msub	w0, w0, w1, w3
  405530:	add	w0, w0, #0x6
  405534:	add	w3, w0, w0, lsl #2
  405538:	lsl	w3, w3, #2
  40553c:	add	w3, w3, #0x1
  405540:	and	w3, w3, #0xfff00fff
  405544:	eor	w3, w3, w2
  405548:	sdiv	w0, w3, w1
  40554c:	msub	w0, w0, w1, w3
  405550:	add	w0, w0, #0x6
  405554:	add	w3, w0, w0, lsl #2
  405558:	lsl	w3, w3, #2
  40555c:	add	w3, w3, #0x1
  405560:	and	w3, w3, #0xfff00fff
  405564:	eor	w3, w3, w2
  405568:	sdiv	w0, w3, w1
  40556c:	msub	w0, w0, w1, w3
  405570:	add	w0, w0, #0x6
  405574:	add	w3, w0, w0, lsl #2
  405578:	lsl	w3, w3, #2
  40557c:	add	w3, w3, #0x1
  405580:	and	w3, w3, #0xfff00fff
  405584:	eor	w3, w3, w2
  405588:	sdiv	w0, w3, w1
  40558c:	msub	w0, w0, w1, w3
  405590:	add	w0, w0, #0x6
  405594:	add	w3, w0, w0, lsl #2
  405598:	lsl	w3, w3, #2
  40559c:	add	w3, w3, #0x1
  4055a0:	and	w3, w3, #0xfff00fff
  4055a4:	eor	w3, w3, w2
  4055a8:	sdiv	w0, w3, w1
  4055ac:	msub	w0, w0, w1, w3
  4055b0:	add	w0, w0, #0x6
  4055b4:	add	w3, w0, w0, lsl #2
  4055b8:	lsl	w3, w3, #2
  4055bc:	add	w3, w3, #0x1
  4055c0:	and	w3, w3, #0xfff00fff
  4055c4:	eor	w3, w3, w2
  4055c8:	sdiv	w0, w3, w1
  4055cc:	msub	w0, w0, w1, w3
  4055d0:	add	w0, w0, #0x6
  4055d4:	add	w3, w0, w0, lsl #2
  4055d8:	lsl	w3, w3, #2
  4055dc:	add	w3, w3, #0x1
  4055e0:	and	w3, w3, #0xfff00fff
  4055e4:	eor	w3, w3, w2
  4055e8:	sdiv	w0, w3, w1
  4055ec:	msub	w0, w0, w1, w3
  4055f0:	add	w0, w0, #0x6
  4055f4:	add	w3, w0, w0, lsl #2
  4055f8:	lsl	w3, w3, #2
  4055fc:	add	w3, w3, #0x1
  405600:	and	w3, w3, #0xfff00fff
  405604:	eor	w3, w3, w2
  405608:	sdiv	w0, w3, w1
  40560c:	msub	w0, w0, w1, w3
  405610:	add	w0, w0, #0x6
  405614:	add	w3, w0, w0, lsl #2
  405618:	lsl	w3, w3, #2
  40561c:	add	w3, w3, #0x1
  405620:	and	w3, w3, #0xfff00fff
  405624:	eor	w3, w3, w2
  405628:	sdiv	w0, w3, w1
  40562c:	msub	w0, w0, w1, w3
  405630:	add	w0, w0, #0x6
  405634:	add	w3, w0, w0, lsl #2
  405638:	lsl	w3, w3, #2
  40563c:	add	w3, w3, #0x1
  405640:	and	w3, w3, #0xfff00fff
  405644:	eor	w3, w3, w2
  405648:	sdiv	w0, w3, w1
  40564c:	msub	w0, w0, w1, w3
  405650:	add	w0, w0, #0x6
  405654:	add	w3, w0, w0, lsl #2
  405658:	lsl	w3, w3, #2
  40565c:	add	w3, w3, #0x1
  405660:	and	w3, w3, #0xfff00fff
  405664:	eor	w3, w3, w2
  405668:	sdiv	w0, w3, w1
  40566c:	msub	w0, w0, w1, w3
  405670:	add	w0, w0, #0x6
  405674:	add	w3, w0, w0, lsl #2
  405678:	lsl	w3, w3, #2
  40567c:	add	w3, w3, #0x1
  405680:	and	w3, w3, #0xfff00fff
  405684:	eor	w3, w3, w2
  405688:	sdiv	w0, w3, w1
  40568c:	msub	w0, w0, w1, w3
  405690:	add	w0, w0, #0x6
  405694:	add	w3, w0, w0, lsl #2
  405698:	lsl	w3, w3, #2
  40569c:	add	w3, w3, #0x1
  4056a0:	and	w3, w3, #0xfff00fff
  4056a4:	eor	w3, w3, w2
  4056a8:	sdiv	w0, w3, w1
  4056ac:	msub	w0, w0, w1, w3
  4056b0:	add	w0, w0, #0x6
  4056b4:	add	w3, w0, w0, lsl #2
  4056b8:	lsl	w3, w3, #2
  4056bc:	add	w3, w3, #0x1
  4056c0:	and	w3, w3, #0xfff00fff
  4056c4:	eor	w3, w3, w2
  4056c8:	sdiv	w0, w3, w1
  4056cc:	msub	w0, w0, w1, w3
  4056d0:	add	w0, w0, #0x6
  4056d4:	add	w3, w0, w0, lsl #2
  4056d8:	lsl	w3, w3, #2
  4056dc:	add	w3, w3, #0x1
  4056e0:	and	w3, w3, #0xfff00fff
  4056e4:	eor	w3, w3, w2
  4056e8:	sdiv	w0, w3, w1
  4056ec:	msub	w0, w0, w1, w3
  4056f0:	add	w0, w0, #0x6
  4056f4:	add	w3, w0, w0, lsl #2
  4056f8:	lsl	w3, w3, #2
  4056fc:	add	w3, w3, #0x1
  405700:	and	w3, w3, #0xfff00fff
  405704:	eor	w3, w3, w2
  405708:	sdiv	w0, w3, w1
  40570c:	msub	w0, w0, w1, w3
  405710:	add	w0, w0, #0x6
  405714:	add	w3, w0, w0, lsl #2
  405718:	lsl	w3, w3, #2
  40571c:	add	w3, w3, #0x1
  405720:	and	w3, w3, #0xfff00fff
  405724:	eor	w3, w3, w2
  405728:	sdiv	w0, w3, w1
  40572c:	msub	w0, w0, w1, w3
  405730:	add	w0, w0, #0x6
  405734:	add	w3, w0, w0, lsl #2
  405738:	lsl	w3, w3, #2
  40573c:	add	w3, w3, #0x1
  405740:	and	w3, w3, #0xfff00fff
  405744:	eor	w3, w3, w2
  405748:	sdiv	w0, w3, w1
  40574c:	msub	w0, w0, w1, w3
  405750:	add	w0, w0, #0x6
  405754:	add	w3, w0, w0, lsl #2
  405758:	lsl	w3, w3, #2
  40575c:	add	w3, w3, #0x1
  405760:	and	w3, w3, #0xfff00fff
  405764:	eor	w3, w3, w2
  405768:	sdiv	w0, w3, w1
  40576c:	msub	w0, w0, w1, w3
  405770:	add	w0, w0, #0x6
  405774:	add	w3, w0, w0, lsl #2
  405778:	lsl	w3, w3, #2
  40577c:	add	w3, w3, #0x1
  405780:	and	w3, w3, #0xfff00fff
  405784:	eor	w3, w3, w2
  405788:	sdiv	w0, w3, w1
  40578c:	msub	w0, w0, w1, w3
  405790:	add	w0, w0, #0x6
  405794:	add	w3, w0, w0, lsl #2
  405798:	lsl	w3, w3, #2
  40579c:	add	w3, w3, #0x1
  4057a0:	and	w3, w3, #0xfff00fff
  4057a4:	eor	w3, w3, w2
  4057a8:	sdiv	w0, w3, w1
  4057ac:	msub	w0, w0, w1, w3
  4057b0:	add	w0, w0, #0x6
  4057b4:	add	w3, w0, w0, lsl #2
  4057b8:	lsl	w3, w3, #2
  4057bc:	add	w3, w3, #0x1
  4057c0:	and	w3, w3, #0xfff00fff
  4057c4:	eor	w3, w3, w2
  4057c8:	sdiv	w0, w3, w1
  4057cc:	msub	w0, w0, w1, w3
  4057d0:	add	w0, w0, #0x6
  4057d4:	add	w3, w0, w0, lsl #2
  4057d8:	lsl	w3, w3, #2
  4057dc:	add	w3, w3, #0x1
  4057e0:	and	w3, w3, #0xfff00fff
  4057e4:	eor	w3, w3, w2
  4057e8:	sdiv	w0, w3, w1
  4057ec:	msub	w0, w0, w1, w3
  4057f0:	add	w0, w0, #0x6
  4057f4:	add	w3, w0, w0, lsl #2
  4057f8:	lsl	w3, w3, #2
  4057fc:	add	w3, w3, #0x1
  405800:	and	w3, w3, #0xfff00fff
  405804:	eor	w3, w3, w2
  405808:	sdiv	w0, w3, w1
  40580c:	msub	w0, w0, w1, w3
  405810:	add	w0, w0, #0x6
  405814:	add	w3, w0, w0, lsl #2
  405818:	lsl	w3, w3, #2
  40581c:	add	w3, w3, #0x1
  405820:	and	w3, w3, #0xfff00fff
  405824:	eor	w3, w3, w2
  405828:	sdiv	w0, w3, w1
  40582c:	msub	w0, w0, w1, w3
  405830:	add	w0, w0, #0x6
  405834:	add	w3, w0, w0, lsl #2
  405838:	lsl	w3, w3, #2
  40583c:	add	w3, w3, #0x1
  405840:	and	w3, w3, #0xfff00fff
  405844:	eor	w3, w3, w2
  405848:	sdiv	w0, w3, w1
  40584c:	msub	w0, w0, w1, w3
  405850:	add	w0, w0, #0x6
  405854:	add	w3, w0, w0, lsl #2
  405858:	lsl	w3, w3, #2
  40585c:	add	w3, w3, #0x1
  405860:	and	w3, w3, #0xfff00fff
  405864:	eor	w3, w3, w2
  405868:	sdiv	w0, w3, w1
  40586c:	msub	w0, w0, w1, w3
  405870:	add	w0, w0, #0x6
  405874:	add	w3, w0, w0, lsl #2
  405878:	lsl	w3, w3, #2
  40587c:	add	w3, w3, #0x1
  405880:	and	w3, w3, #0xfff00fff
  405884:	eor	w3, w3, w2
  405888:	sdiv	w0, w3, w1
  40588c:	msub	w0, w0, w1, w3
  405890:	add	w0, w0, #0x6
  405894:	add	w3, w0, w0, lsl #2
  405898:	lsl	w3, w3, #2
  40589c:	add	w3, w3, #0x1
  4058a0:	and	w3, w3, #0xfff00fff
  4058a4:	eor	w3, w3, w2
  4058a8:	sdiv	w0, w3, w1
  4058ac:	msub	w0, w0, w1, w3
  4058b0:	add	w0, w0, #0x6
  4058b4:	add	w3, w0, w0, lsl #2
  4058b8:	lsl	w3, w3, #2
  4058bc:	add	w3, w3, #0x1
  4058c0:	and	w3, w3, #0xfff00fff
  4058c4:	eor	w3, w3, w2
  4058c8:	sdiv	w0, w3, w1
  4058cc:	msub	w0, w0, w1, w3
  4058d0:	add	w0, w0, #0x6
  4058d4:	add	w3, w0, w0, lsl #2
  4058d8:	lsl	w3, w3, #2
  4058dc:	add	w3, w3, #0x1
  4058e0:	and	w3, w3, #0xfff00fff
  4058e4:	eor	w3, w3, w2
  4058e8:	sdiv	w0, w3, w1
  4058ec:	msub	w0, w0, w1, w3
  4058f0:	add	w0, w0, #0x6
  4058f4:	add	w3, w0, w0, lsl #2
  4058f8:	lsl	w3, w3, #2
  4058fc:	add	w3, w3, #0x1
  405900:	and	w3, w3, #0xfff00fff
  405904:	eor	w3, w3, w2
  405908:	sdiv	w0, w3, w1
  40590c:	msub	w0, w0, w1, w3
  405910:	add	w0, w0, #0x6
  405914:	add	w3, w0, w0, lsl #2
  405918:	lsl	w3, w3, #2
  40591c:	add	w3, w3, #0x1
  405920:	and	w3, w3, #0xfff00fff
  405924:	eor	w3, w3, w2
  405928:	sdiv	w0, w3, w1
  40592c:	msub	w0, w0, w1, w3
  405930:	add	w0, w0, #0x6
  405934:	add	w3, w0, w0, lsl #2
  405938:	lsl	w3, w3, #2
  40593c:	add	w3, w3, #0x1
  405940:	and	w3, w3, #0xfff00fff
  405944:	eor	w3, w3, w2
  405948:	sdiv	w0, w3, w1
  40594c:	msub	w0, w0, w1, w3
  405950:	add	w0, w0, #0x6
  405954:	add	w3, w0, w0, lsl #2
  405958:	lsl	w3, w3, #2
  40595c:	add	w3, w3, #0x1
  405960:	and	w3, w3, #0xfff00fff
  405964:	eor	w3, w3, w2
  405968:	sdiv	w0, w3, w1
  40596c:	msub	w0, w0, w1, w3
  405970:	add	w0, w0, #0x6
  405974:	add	w3, w0, w0, lsl #2
  405978:	lsl	w3, w3, #2
  40597c:	add	w3, w3, #0x1
  405980:	and	w3, w3, #0xfff00fff
  405984:	eor	w3, w3, w2
  405988:	sdiv	w0, w3, w1
  40598c:	msub	w0, w0, w1, w3
  405990:	add	w0, w0, #0x6
  405994:	add	w3, w0, w0, lsl #2
  405998:	lsl	w3, w3, #2
  40599c:	add	w3, w3, #0x1
  4059a0:	and	w3, w3, #0xfff00fff
  4059a4:	eor	w3, w3, w2
  4059a8:	sdiv	w0, w3, w1
  4059ac:	msub	w0, w0, w1, w3
  4059b0:	add	w0, w0, #0x6
  4059b4:	add	w3, w0, w0, lsl #2
  4059b8:	lsl	w3, w3, #2
  4059bc:	add	w3, w3, #0x1
  4059c0:	and	w3, w3, #0xfff00fff
  4059c4:	eor	w3, w3, w2
  4059c8:	sdiv	w0, w3, w1
  4059cc:	msub	w0, w0, w1, w3
  4059d0:	add	w0, w0, #0x6
  4059d4:	add	w3, w0, w0, lsl #2
  4059d8:	lsl	w3, w3, #2
  4059dc:	add	w3, w3, #0x1
  4059e0:	and	w3, w3, #0xfff00fff
  4059e4:	eor	w3, w3, w2
  4059e8:	sdiv	w0, w3, w1
  4059ec:	msub	w0, w0, w1, w3
  4059f0:	add	w0, w0, #0x6
  4059f4:	add	w3, w0, w0, lsl #2
  4059f8:	lsl	w3, w3, #2
  4059fc:	add	w3, w3, #0x1
  405a00:	and	w3, w3, #0xfff00fff
  405a04:	eor	w3, w3, w2
  405a08:	sdiv	w0, w3, w1
  405a0c:	msub	w0, w0, w1, w3
  405a10:	add	w0, w0, #0x6
  405a14:	add	w3, w0, w0, lsl #2
  405a18:	lsl	w3, w3, #2
  405a1c:	add	w3, w3, #0x1
  405a20:	and	w3, w3, #0xfff00fff
  405a24:	eor	w3, w3, w2
  405a28:	sdiv	w0, w3, w1
  405a2c:	msub	w0, w0, w1, w3
  405a30:	add	w0, w0, #0x6
  405a34:	add	w3, w0, w0, lsl #2
  405a38:	lsl	w3, w3, #2
  405a3c:	add	w3, w3, #0x1
  405a40:	and	w3, w3, #0xfff00fff
  405a44:	eor	w3, w3, w2
  405a48:	sdiv	w0, w3, w1
  405a4c:	msub	w0, w0, w1, w3
  405a50:	add	w0, w0, #0x6
  405a54:	add	w3, w0, w0, lsl #2
  405a58:	lsl	w3, w3, #2
  405a5c:	add	w3, w3, #0x1
  405a60:	and	w3, w3, #0xfff00fff
  405a64:	eor	w3, w3, w2
  405a68:	sdiv	w0, w3, w1
  405a6c:	msub	w0, w0, w1, w3
  405a70:	add	w0, w0, #0x6
  405a74:	add	w3, w0, w0, lsl #2
  405a78:	lsl	w3, w3, #2
  405a7c:	add	w3, w3, #0x1
  405a80:	and	w3, w3, #0xfff00fff
  405a84:	eor	w3, w3, w2
  405a88:	sdiv	w0, w3, w1
  405a8c:	msub	w0, w0, w1, w3
  405a90:	add	w0, w0, #0x6
  405a94:	add	w3, w0, w0, lsl #2
  405a98:	lsl	w3, w3, #2
  405a9c:	add	w3, w3, #0x1
  405aa0:	and	w3, w3, #0xfff00fff
  405aa4:	eor	w3, w3, w2
  405aa8:	sdiv	w0, w3, w1
  405aac:	msub	w0, w0, w1, w3
  405ab0:	add	w0, w0, #0x6
  405ab4:	add	w3, w0, w0, lsl #2
  405ab8:	lsl	w3, w3, #2
  405abc:	add	w3, w3, #0x1
  405ac0:	and	w3, w3, #0xfff00fff
  405ac4:	eor	w3, w3, w2
  405ac8:	sdiv	w0, w3, w1
  405acc:	msub	w0, w0, w1, w3
  405ad0:	add	w0, w0, #0x6
  405ad4:	add	w3, w0, w0, lsl #2
  405ad8:	lsl	w3, w3, #2
  405adc:	add	w3, w3, #0x1
  405ae0:	and	w3, w3, #0xfff00fff
  405ae4:	eor	w3, w3, w2
  405ae8:	sdiv	w0, w3, w1
  405aec:	msub	w0, w0, w1, w3
  405af0:	add	w0, w0, #0x6
  405af4:	add	w3, w0, w0, lsl #2
  405af8:	lsl	w3, w3, #2
  405afc:	add	w3, w3, #0x1
  405b00:	and	w3, w3, #0xfff00fff
  405b04:	eor	w3, w3, w2
  405b08:	sdiv	w0, w3, w1
  405b0c:	msub	w0, w0, w1, w3
  405b10:	add	w0, w0, #0x6
  405b14:	add	w3, w0, w0, lsl #2
  405b18:	lsl	w3, w3, #2
  405b1c:	add	w3, w3, #0x1
  405b20:	and	w3, w3, #0xfff00fff
  405b24:	eor	w3, w3, w2
  405b28:	sdiv	w0, w3, w1
  405b2c:	msub	w0, w0, w1, w3
  405b30:	add	w0, w0, #0x6
  405b34:	add	w3, w0, w0, lsl #2
  405b38:	lsl	w3, w3, #2
  405b3c:	add	w3, w3, #0x1
  405b40:	and	w3, w3, #0xfff00fff
  405b44:	eor	w3, w3, w2
  405b48:	sdiv	w0, w3, w1
  405b4c:	msub	w0, w0, w1, w3
  405b50:	add	w0, w0, #0x6
  405b54:	add	w3, w0, w0, lsl #2
  405b58:	lsl	w3, w3, #2
  405b5c:	add	w3, w3, #0x1
  405b60:	and	w3, w3, #0xfff00fff
  405b64:	eor	w3, w3, w2
  405b68:	sdiv	w0, w3, w1
  405b6c:	msub	w0, w0, w1, w3
  405b70:	add	w0, w0, #0x6
  405b74:	add	w3, w0, w0, lsl #2
  405b78:	lsl	w3, w3, #2
  405b7c:	add	w3, w3, #0x1
  405b80:	and	w3, w3, #0xfff00fff
  405b84:	eor	w3, w3, w2
  405b88:	sdiv	w0, w3, w1
  405b8c:	msub	w0, w0, w1, w3
  405b90:	add	w0, w0, #0x6
  405b94:	add	w3, w0, w0, lsl #2
  405b98:	lsl	w3, w3, #2
  405b9c:	add	w3, w3, #0x1
  405ba0:	and	w3, w3, #0xfff00fff
  405ba4:	eor	w3, w3, w2
  405ba8:	sdiv	w0, w3, w1
  405bac:	msub	w0, w0, w1, w3
  405bb0:	add	w0, w0, #0x6
  405bb4:	add	w3, w0, w0, lsl #2
  405bb8:	lsl	w3, w3, #2
  405bbc:	add	w3, w3, #0x1
  405bc0:	and	w3, w3, #0xfff00fff
  405bc4:	eor	w3, w3, w2
  405bc8:	sdiv	w0, w3, w1
  405bcc:	msub	w0, w0, w1, w3
  405bd0:	add	w0, w0, #0x6
  405bd4:	add	w3, w0, w0, lsl #2
  405bd8:	lsl	w3, w3, #2
  405bdc:	add	w3, w3, #0x1
  405be0:	and	w3, w3, #0xfff00fff
  405be4:	eor	w3, w3, w2
  405be8:	sdiv	w0, w3, w1
  405bec:	msub	w0, w0, w1, w3
  405bf0:	add	w0, w0, #0x6
  405bf4:	add	w3, w0, w0, lsl #2
  405bf8:	lsl	w3, w3, #2
  405bfc:	add	w3, w3, #0x1
  405c00:	and	w3, w3, #0xfff00fff
  405c04:	eor	w3, w3, w2
  405c08:	sdiv	w0, w3, w1
  405c0c:	msub	w0, w0, w1, w3
  405c10:	add	w0, w0, #0x6
  405c14:	add	w3, w0, w0, lsl #2
  405c18:	lsl	w3, w3, #2
  405c1c:	add	w3, w3, #0x1
  405c20:	and	w3, w3, #0xfff00fff
  405c24:	eor	w3, w3, w2
  405c28:	sdiv	w0, w3, w1
  405c2c:	msub	w0, w0, w1, w3
  405c30:	add	w0, w0, #0x6
  405c34:	add	w3, w0, w0, lsl #2
  405c38:	lsl	w3, w3, #2
  405c3c:	add	w3, w3, #0x1
  405c40:	and	w3, w3, #0xfff00fff
  405c44:	eor	w3, w3, w2
  405c48:	sdiv	w0, w3, w1
  405c4c:	msub	w0, w0, w1, w3
  405c50:	add	w0, w0, #0x6
  405c54:	add	w3, w0, w0, lsl #2
  405c58:	lsl	w3, w3, #2
  405c5c:	add	w3, w3, #0x1
  405c60:	and	w3, w3, #0xfff00fff
  405c64:	eor	w3, w3, w2
  405c68:	sdiv	w0, w3, w1
  405c6c:	msub	w0, w0, w1, w3
  405c70:	add	w0, w0, #0x6
  405c74:	add	w3, w0, w0, lsl #2
  405c78:	lsl	w3, w3, #2
  405c7c:	add	w3, w3, #0x1
  405c80:	and	w3, w3, #0xfff00fff
  405c84:	eor	w3, w3, w2
  405c88:	sdiv	w0, w3, w1
  405c8c:	msub	w0, w0, w1, w3
  405c90:	add	w0, w0, #0x6
  405c94:	add	w3, w0, w0, lsl #2
  405c98:	lsl	w3, w3, #2
  405c9c:	add	w3, w3, #0x1
  405ca0:	and	w3, w3, #0xfff00fff
  405ca4:	eor	w3, w3, w2
  405ca8:	sdiv	w0, w3, w1
  405cac:	msub	w0, w0, w1, w3
  405cb0:	add	w0, w0, #0x6
  405cb4:	add	w3, w0, w0, lsl #2
  405cb8:	lsl	w3, w3, #2
  405cbc:	add	w3, w3, #0x1
  405cc0:	and	w3, w3, #0xfff00fff
  405cc4:	eor	w3, w3, w2
  405cc8:	sdiv	w0, w3, w1
  405ccc:	msub	w0, w0, w1, w3
  405cd0:	add	w0, w0, #0x6
  405cd4:	add	w3, w0, w0, lsl #2
  405cd8:	lsl	w3, w3, #2
  405cdc:	add	w3, w3, #0x1
  405ce0:	and	w3, w3, #0xfff00fff
  405ce4:	eor	w3, w3, w2
  405ce8:	sdiv	w0, w3, w1
  405cec:	msub	w0, w0, w1, w3
  405cf0:	add	w0, w0, #0x6
  405cf4:	add	w3, w0, w0, lsl #2
  405cf8:	lsl	w3, w3, #2
  405cfc:	add	w3, w3, #0x1
  405d00:	and	w3, w3, #0xfff00fff
  405d04:	eor	w3, w3, w2
  405d08:	sdiv	w0, w3, w1
  405d0c:	msub	w0, w0, w1, w3
  405d10:	add	w0, w0, #0x6
  405d14:	add	w3, w0, w0, lsl #2
  405d18:	lsl	w3, w3, #2
  405d1c:	add	w3, w3, #0x1
  405d20:	and	w3, w3, #0xfff00fff
  405d24:	eor	w3, w3, w2
  405d28:	sdiv	w0, w3, w1
  405d2c:	msub	w0, w0, w1, w3
  405d30:	add	w0, w0, #0x6
  405d34:	add	w3, w0, w0, lsl #2
  405d38:	lsl	w3, w3, #2
  405d3c:	add	w3, w3, #0x1
  405d40:	and	w3, w3, #0xfff00fff
  405d44:	eor	w3, w3, w2
  405d48:	sdiv	w0, w3, w1
  405d4c:	msub	w0, w0, w1, w3
  405d50:	add	w0, w0, #0x6
  405d54:	add	w3, w0, w0, lsl #2
  405d58:	lsl	w3, w3, #2
  405d5c:	add	w3, w3, #0x1
  405d60:	and	w3, w3, #0xfff00fff
  405d64:	eor	w3, w3, w2
  405d68:	sdiv	w0, w3, w1
  405d6c:	msub	w0, w0, w1, w3
  405d70:	add	w0, w0, #0x6
  405d74:	add	w3, w0, w0, lsl #2
  405d78:	lsl	w3, w3, #2
  405d7c:	add	w3, w3, #0x1
  405d80:	and	w3, w3, #0xfff00fff
  405d84:	eor	w3, w3, w2
  405d88:	sdiv	w0, w3, w1
  405d8c:	msub	w0, w0, w1, w3
  405d90:	add	w0, w0, #0x6
  405d94:	add	w3, w0, w0, lsl #2
  405d98:	lsl	w3, w3, #2
  405d9c:	add	w3, w3, #0x1
  405da0:	and	w3, w3, #0xfff00fff
  405da4:	eor	w3, w3, w2
  405da8:	sdiv	w0, w3, w1
  405dac:	msub	w0, w0, w1, w3
  405db0:	add	w0, w0, #0x6
  405db4:	add	w3, w0, w0, lsl #2
  405db8:	lsl	w3, w3, #2
  405dbc:	add	w3, w3, #0x1
  405dc0:	and	w3, w3, #0xfff00fff
  405dc4:	eor	w3, w3, w2
  405dc8:	sdiv	w0, w3, w1
  405dcc:	msub	w0, w0, w1, w3
  405dd0:	add	w0, w0, #0x6
  405dd4:	add	w3, w0, w0, lsl #2
  405dd8:	lsl	w3, w3, #2
  405ddc:	add	w3, w3, #0x1
  405de0:	and	w3, w3, #0xfff00fff
  405de4:	eor	w3, w3, w2
  405de8:	sdiv	w0, w3, w1
  405dec:	msub	w0, w0, w1, w3
  405df0:	add	w0, w0, #0x6
  405df4:	add	w3, w0, w0, lsl #2
  405df8:	lsl	w3, w3, #2
  405dfc:	add	w3, w3, #0x1
  405e00:	and	w3, w3, #0xfff00fff
  405e04:	eor	w3, w3, w2
  405e08:	sdiv	w0, w3, w1
  405e0c:	msub	w0, w0, w1, w3
  405e10:	add	w0, w0, #0x6
  405e14:	add	w3, w0, w0, lsl #2
  405e18:	lsl	w3, w3, #2
  405e1c:	add	w3, w3, #0x1
  405e20:	and	w3, w3, #0xfff00fff
  405e24:	eor	w3, w3, w2
  405e28:	sdiv	w0, w3, w1
  405e2c:	msub	w0, w0, w1, w3
  405e30:	add	w0, w0, #0x6
  405e34:	add	w3, w0, w0, lsl #2
  405e38:	lsl	w3, w3, #2
  405e3c:	add	w3, w3, #0x1
  405e40:	and	w3, w3, #0xfff00fff
  405e44:	eor	w3, w3, w2
  405e48:	sdiv	w0, w3, w1
  405e4c:	msub	w0, w0, w1, w3
  405e50:	add	w0, w0, #0x6
  405e54:	add	w3, w0, w0, lsl #2
  405e58:	lsl	w3, w3, #2
  405e5c:	add	w3, w3, #0x1
  405e60:	and	w3, w3, #0xfff00fff
  405e64:	eor	w3, w3, w2
  405e68:	sdiv	w0, w3, w1
  405e6c:	msub	w0, w0, w1, w3
  405e70:	add	w0, w0, #0x6
  405e74:	add	w3, w0, w0, lsl #2
  405e78:	lsl	w3, w3, #2
  405e7c:	add	w3, w3, #0x1
  405e80:	and	w3, w3, #0xfff00fff
  405e84:	eor	w3, w3, w2
  405e88:	sdiv	w0, w3, w1
  405e8c:	msub	w0, w0, w1, w3
  405e90:	add	w0, w0, #0x6
  405e94:	add	w3, w0, w0, lsl #2
  405e98:	lsl	w3, w3, #2
  405e9c:	add	w3, w3, #0x1
  405ea0:	and	w3, w3, #0xfff00fff
  405ea4:	eor	w3, w3, w2
  405ea8:	sdiv	w0, w3, w1
  405eac:	msub	w0, w0, w1, w3
  405eb0:	add	w0, w0, #0x6
  405eb4:	add	w3, w0, w0, lsl #2
  405eb8:	lsl	w3, w3, #2
  405ebc:	add	w3, w3, #0x1
  405ec0:	and	w3, w3, #0xfff00fff
  405ec4:	eor	w3, w3, w2
  405ec8:	sdiv	w0, w3, w1
  405ecc:	msub	w0, w0, w1, w3
  405ed0:	add	w0, w0, #0x6
  405ed4:	add	w3, w0, w0, lsl #2
  405ed8:	lsl	w3, w3, #2
  405edc:	add	w3, w3, #0x1
  405ee0:	and	w3, w3, #0xfff00fff
  405ee4:	eor	w3, w3, w2
  405ee8:	sdiv	w0, w3, w1
  405eec:	msub	w0, w0, w1, w3
  405ef0:	add	w0, w0, #0x6
  405ef4:	add	w3, w0, w0, lsl #2
  405ef8:	lsl	w3, w3, #2
  405efc:	add	w3, w3, #0x1
  405f00:	and	w3, w3, #0xfff00fff
  405f04:	eor	w3, w3, w2
  405f08:	sdiv	w0, w3, w1
  405f0c:	msub	w0, w0, w1, w3
  405f10:	add	w0, w0, #0x6
  405f14:	add	w3, w0, w0, lsl #2
  405f18:	lsl	w3, w3, #2
  405f1c:	add	w3, w3, #0x1
  405f20:	and	w3, w3, #0xfff00fff
  405f24:	eor	w3, w3, w2
  405f28:	sdiv	w0, w3, w1
  405f2c:	msub	w0, w0, w1, w3
  405f30:	add	w0, w0, #0x6
  405f34:	add	w3, w0, w0, lsl #2
  405f38:	lsl	w3, w3, #2
  405f3c:	add	w3, w3, #0x1
  405f40:	and	w3, w3, #0xfff00fff
  405f44:	eor	w3, w3, w2
  405f48:	sdiv	w0, w3, w1
  405f4c:	msub	w0, w0, w1, w3
  405f50:	add	w0, w0, #0x6
  405f54:	add	w3, w0, w0, lsl #2
  405f58:	lsl	w3, w3, #2
  405f5c:	add	w3, w3, #0x1
  405f60:	and	w3, w3, #0xfff00fff
  405f64:	eor	w3, w3, w2
  405f68:	sdiv	w0, w3, w1
  405f6c:	msub	w0, w0, w1, w3
  405f70:	add	w0, w0, #0x6
  405f74:	add	w3, w0, w0, lsl #2
  405f78:	lsl	w3, w3, #2
  405f7c:	add	w3, w3, #0x1
  405f80:	and	w3, w3, #0xfff00fff
  405f84:	eor	w3, w3, w2
  405f88:	sdiv	w0, w3, w1
  405f8c:	msub	w0, w0, w1, w3
  405f90:	add	w0, w0, #0x6
  405f94:	add	w3, w0, w0, lsl #2
  405f98:	lsl	w3, w3, #2
  405f9c:	add	w3, w3, #0x1
  405fa0:	and	w3, w3, #0xfff00fff
  405fa4:	eor	w3, w3, w2
  405fa8:	sdiv	w0, w3, w1
  405fac:	msub	w0, w0, w1, w3
  405fb0:	add	w0, w0, #0x6
  405fb4:	add	w3, w0, w0, lsl #2
  405fb8:	lsl	w3, w3, #2
  405fbc:	add	w3, w3, #0x1
  405fc0:	and	w3, w3, #0xfff00fff
  405fc4:	eor	w3, w3, w2
  405fc8:	sdiv	w0, w3, w1
  405fcc:	msub	w0, w0, w1, w3
  405fd0:	add	w0, w0, #0x6
  405fd4:	add	w3, w0, w0, lsl #2
  405fd8:	lsl	w3, w3, #2
  405fdc:	add	w3, w3, #0x1
  405fe0:	and	w3, w3, #0xfff00fff
  405fe4:	eor	w3, w3, w2
  405fe8:	sdiv	w0, w3, w1
  405fec:	msub	w0, w0, w1, w3
  405ff0:	add	w0, w0, #0x6
  405ff4:	add	w3, w0, w0, lsl #2
  405ff8:	lsl	w3, w3, #2
  405ffc:	add	w3, w3, #0x1
  406000:	and	w3, w3, #0xfff00fff
  406004:	eor	w3, w3, w2
  406008:	sdiv	w0, w3, w1
  40600c:	msub	w0, w0, w1, w3
  406010:	add	w0, w0, #0x6
  406014:	add	w3, w0, w0, lsl #2
  406018:	lsl	w3, w3, #2
  40601c:	add	w3, w3, #0x1
  406020:	and	w3, w3, #0xfff00fff
  406024:	eor	w3, w3, w2
  406028:	sdiv	w0, w3, w1
  40602c:	msub	w0, w0, w1, w3
  406030:	add	w0, w0, #0x6
  406034:	add	w3, w0, w0, lsl #2
  406038:	lsl	w3, w3, #2
  40603c:	add	w3, w3, #0x1
  406040:	and	w3, w3, #0xfff00fff
  406044:	eor	w3, w3, w2
  406048:	sdiv	w0, w3, w1
  40604c:	msub	w0, w0, w1, w3
  406050:	add	w0, w0, #0x6
  406054:	add	w3, w0, w0, lsl #2
  406058:	lsl	w3, w3, #2
  40605c:	add	w3, w3, #0x1
  406060:	and	w3, w3, #0xfff00fff
  406064:	eor	w3, w3, w2
  406068:	sdiv	w0, w3, w1
  40606c:	msub	w0, w0, w1, w3
  406070:	add	w0, w0, #0x6
  406074:	add	w3, w0, w0, lsl #2
  406078:	lsl	w3, w3, #2
  40607c:	add	w3, w3, #0x1
  406080:	and	w3, w3, #0xfff00fff
  406084:	eor	w3, w3, w2
  406088:	sdiv	w0, w3, w1
  40608c:	msub	w0, w0, w1, w3
  406090:	add	w0, w0, #0x6
  406094:	add	w3, w0, w0, lsl #2
  406098:	lsl	w3, w3, #2
  40609c:	add	w3, w3, #0x1
  4060a0:	and	w3, w3, #0xfff00fff
  4060a4:	eor	w3, w3, w2
  4060a8:	sdiv	w0, w3, w1
  4060ac:	msub	w0, w0, w1, w3
  4060b0:	add	w0, w0, #0x6
  4060b4:	add	w3, w0, w0, lsl #2
  4060b8:	lsl	w3, w3, #2
  4060bc:	add	w3, w3, #0x1
  4060c0:	and	w3, w3, #0xfff00fff
  4060c4:	eor	w3, w3, w2
  4060c8:	sdiv	w0, w3, w1
  4060cc:	msub	w0, w0, w1, w3
  4060d0:	add	w0, w0, #0x6
  4060d4:	add	w3, w0, w0, lsl #2
  4060d8:	lsl	w3, w3, #2
  4060dc:	add	w3, w3, #0x1
  4060e0:	and	w3, w3, #0xfff00fff
  4060e4:	eor	w3, w3, w2
  4060e8:	sdiv	w0, w3, w1
  4060ec:	msub	w0, w0, w1, w3
  4060f0:	add	w0, w0, #0x6
  4060f4:	add	w3, w0, w0, lsl #2
  4060f8:	lsl	w3, w3, #2
  4060fc:	add	w3, w3, #0x1
  406100:	and	w3, w3, #0xfff00fff
  406104:	eor	w3, w3, w2
  406108:	sdiv	w0, w3, w1
  40610c:	msub	w0, w0, w1, w3
  406110:	add	w0, w0, #0x6
  406114:	add	w3, w0, w0, lsl #2
  406118:	lsl	w3, w3, #2
  40611c:	add	w3, w3, #0x1
  406120:	and	w3, w3, #0xfff00fff
  406124:	eor	w3, w3, w2
  406128:	sdiv	w0, w3, w1
  40612c:	msub	w0, w0, w1, w3
  406130:	add	w0, w0, #0x6
  406134:	add	w3, w0, w0, lsl #2
  406138:	lsl	w3, w3, #2
  40613c:	add	w3, w3, #0x1
  406140:	and	w3, w3, #0xfff00fff
  406144:	eor	w3, w3, w2
  406148:	sdiv	w0, w3, w1
  40614c:	msub	w0, w0, w1, w3
  406150:	add	w0, w0, #0x6
  406154:	add	w3, w0, w0, lsl #2
  406158:	lsl	w3, w3, #2
  40615c:	add	w3, w3, #0x1
  406160:	and	w3, w3, #0xfff00fff
  406164:	eor	w3, w3, w2
  406168:	sdiv	w0, w3, w1
  40616c:	msub	w0, w0, w1, w3
  406170:	add	w0, w0, #0x6
  406174:	add	w3, w0, w0, lsl #2
  406178:	lsl	w3, w3, #2
  40617c:	add	w3, w3, #0x1
  406180:	and	w3, w3, #0xfff00fff
  406184:	eor	w3, w3, w2
  406188:	sdiv	w0, w3, w1
  40618c:	msub	w0, w0, w1, w3
  406190:	add	w0, w0, #0x6
  406194:	add	w3, w0, w0, lsl #2
  406198:	lsl	w3, w3, #2
  40619c:	add	w3, w3, #0x1
  4061a0:	and	w3, w3, #0xfff00fff
  4061a4:	eor	w3, w3, w2
  4061a8:	sdiv	w0, w3, w1
  4061ac:	msub	w0, w0, w1, w3
  4061b0:	add	w0, w0, #0x6
  4061b4:	add	w3, w0, w0, lsl #2
  4061b8:	lsl	w3, w3, #2
  4061bc:	add	w3, w3, #0x1
  4061c0:	and	w3, w3, #0xfff00fff
  4061c4:	eor	w3, w3, w2
  4061c8:	sdiv	w0, w3, w1
  4061cc:	msub	w0, w0, w1, w3
  4061d0:	add	w0, w0, #0x6
  4061d4:	add	w3, w0, w0, lsl #2
  4061d8:	lsl	w3, w3, #2
  4061dc:	add	w3, w3, #0x1
  4061e0:	and	w3, w3, #0xfff00fff
  4061e4:	eor	w3, w3, w2
  4061e8:	sdiv	w0, w3, w1
  4061ec:	msub	w0, w0, w1, w3
  4061f0:	add	w0, w0, #0x6
  4061f4:	add	w3, w0, w0, lsl #2
  4061f8:	lsl	w3, w3, #2
  4061fc:	add	w3, w3, #0x1
  406200:	and	w3, w3, #0xfff00fff
  406204:	eor	w3, w3, w2
  406208:	sdiv	w0, w3, w1
  40620c:	msub	w0, w0, w1, w3
  406210:	add	w0, w0, #0x6
  406214:	add	w3, w0, w0, lsl #2
  406218:	lsl	w3, w3, #2
  40621c:	add	w3, w3, #0x1
  406220:	and	w3, w3, #0xfff00fff
  406224:	eor	w3, w3, w2
  406228:	sdiv	w0, w3, w1
  40622c:	msub	w0, w0, w1, w3
  406230:	add	w0, w0, #0x6
  406234:	add	w3, w0, w0, lsl #2
  406238:	lsl	w3, w3, #2
  40623c:	add	w3, w3, #0x1
  406240:	and	w3, w3, #0xfff00fff
  406244:	eor	w3, w3, w2
  406248:	sdiv	w0, w3, w1
  40624c:	msub	w0, w0, w1, w3
  406250:	add	w0, w0, #0x6
  406254:	add	w3, w0, w0, lsl #2
  406258:	lsl	w3, w3, #2
  40625c:	add	w3, w3, #0x1
  406260:	and	w3, w3, #0xfff00fff
  406264:	eor	w3, w3, w2
  406268:	sdiv	w0, w3, w1
  40626c:	msub	w0, w0, w1, w3
  406270:	add	w0, w0, #0x6
  406274:	add	w3, w0, w0, lsl #2
  406278:	lsl	w3, w3, #2
  40627c:	add	w3, w3, #0x1
  406280:	and	w3, w3, #0xfff00fff
  406284:	eor	w3, w3, w2
  406288:	sdiv	w0, w3, w1
  40628c:	msub	w0, w0, w1, w3
  406290:	add	w0, w0, #0x6
  406294:	add	w3, w0, w0, lsl #2
  406298:	lsl	w3, w3, #2
  40629c:	add	w3, w3, #0x1
  4062a0:	and	w3, w3, #0xfff00fff
  4062a4:	eor	w3, w3, w2
  4062a8:	sdiv	w0, w3, w1
  4062ac:	msub	w0, w0, w1, w3
  4062b0:	add	w0, w0, #0x6
  4062b4:	add	w3, w0, w0, lsl #2
  4062b8:	lsl	w3, w3, #2
  4062bc:	add	w3, w3, #0x1
  4062c0:	and	w3, w3, #0xfff00fff
  4062c4:	eor	w3, w3, w2
  4062c8:	sdiv	w0, w3, w1
  4062cc:	msub	w0, w0, w1, w3
  4062d0:	add	w0, w0, #0x6
  4062d4:	add	w3, w0, w0, lsl #2
  4062d8:	lsl	w3, w3, #2
  4062dc:	add	w3, w3, #0x1
  4062e0:	and	w3, w3, #0xfff00fff
  4062e4:	eor	w3, w3, w2
  4062e8:	sdiv	w0, w3, w1
  4062ec:	msub	w0, w0, w1, w3
  4062f0:	add	w0, w0, #0x6
  4062f4:	add	w3, w0, w0, lsl #2
  4062f8:	lsl	w3, w3, #2
  4062fc:	add	w3, w3, #0x1
  406300:	and	w3, w3, #0xfff00fff
  406304:	eor	w3, w3, w2
  406308:	sdiv	w0, w3, w1
  40630c:	msub	w0, w0, w1, w3
  406310:	add	w0, w0, #0x6
  406314:	add	w3, w0, w0, lsl #2
  406318:	lsl	w3, w3, #2
  40631c:	add	w3, w3, #0x1
  406320:	and	w3, w3, #0xfff00fff
  406324:	eor	w3, w3, w2
  406328:	sdiv	w0, w3, w1
  40632c:	msub	w0, w0, w1, w3
  406330:	add	w0, w0, #0x6
  406334:	add	w3, w0, w0, lsl #2
  406338:	lsl	w3, w3, #2
  40633c:	add	w3, w3, #0x1
  406340:	and	w3, w3, #0xfff00fff
  406344:	eor	w3, w3, w2
  406348:	sdiv	w0, w3, w1
  40634c:	msub	w0, w0, w1, w3
  406350:	add	w0, w0, #0x6
  406354:	add	w3, w0, w0, lsl #2
  406358:	lsl	w3, w3, #2
  40635c:	add	w3, w3, #0x1
  406360:	and	w3, w3, #0xfff00fff
  406364:	eor	w3, w3, w2
  406368:	sdiv	w0, w3, w1
  40636c:	msub	w0, w0, w1, w3
  406370:	add	w0, w0, #0x6
  406374:	add	w3, w0, w0, lsl #2
  406378:	lsl	w3, w3, #2
  40637c:	add	w3, w3, #0x1
  406380:	and	w3, w3, #0xfff00fff
  406384:	eor	w3, w3, w2
  406388:	sdiv	w0, w3, w1
  40638c:	msub	w0, w0, w1, w3
  406390:	add	w0, w0, #0x6
  406394:	add	w3, w0, w0, lsl #2
  406398:	lsl	w3, w3, #2
  40639c:	add	w3, w3, #0x1
  4063a0:	and	w3, w3, #0xfff00fff
  4063a4:	eor	w3, w3, w2
  4063a8:	sdiv	w0, w3, w1
  4063ac:	msub	w0, w0, w1, w3
  4063b0:	add	w0, w0, #0x6
  4063b4:	add	w3, w0, w0, lsl #2
  4063b8:	lsl	w3, w3, #2
  4063bc:	add	w3, w3, #0x1
  4063c0:	and	w3, w3, #0xfff00fff
  4063c4:	eor	w3, w3, w2
  4063c8:	sdiv	w0, w3, w1
  4063cc:	msub	w0, w0, w1, w3
  4063d0:	add	w0, w0, #0x6
  4063d4:	add	w3, w0, w0, lsl #2
  4063d8:	lsl	w3, w3, #2
  4063dc:	add	w3, w3, #0x1
  4063e0:	and	w3, w3, #0xfff00fff
  4063e4:	eor	w3, w3, w2
  4063e8:	sdiv	w0, w3, w1
  4063ec:	msub	w0, w0, w1, w3
  4063f0:	add	w0, w0, #0x6
  4063f4:	add	w3, w0, w0, lsl #2
  4063f8:	lsl	w3, w3, #2
  4063fc:	add	w3, w3, #0x1
  406400:	and	w3, w3, #0xfff00fff
  406404:	eor	w3, w3, w2
  406408:	sdiv	w0, w3, w1
  40640c:	msub	w0, w0, w1, w3
  406410:	add	w0, w0, #0x6
  406414:	add	w3, w0, w0, lsl #2
  406418:	lsl	w3, w3, #2
  40641c:	add	w3, w3, #0x1
  406420:	and	w3, w3, #0xfff00fff
  406424:	eor	w3, w3, w2
  406428:	sdiv	w0, w3, w1
  40642c:	msub	w0, w0, w1, w3
  406430:	add	w0, w0, #0x6
  406434:	add	w3, w0, w0, lsl #2
  406438:	lsl	w3, w3, #2
  40643c:	add	w3, w3, #0x1
  406440:	and	w3, w3, #0xfff00fff
  406444:	eor	w3, w3, w2
  406448:	sdiv	w0, w3, w1
  40644c:	msub	w0, w0, w1, w3
  406450:	add	w0, w0, #0x6
  406454:	add	w3, w0, w0, lsl #2
  406458:	lsl	w3, w3, #2
  40645c:	add	w3, w3, #0x1
  406460:	and	w3, w3, #0xfff00fff
  406464:	eor	w3, w3, w2
  406468:	sdiv	w0, w3, w1
  40646c:	msub	w0, w0, w1, w3
  406470:	add	w0, w0, #0x6
  406474:	add	w3, w0, w0, lsl #2
  406478:	lsl	w3, w3, #2
  40647c:	add	w3, w3, #0x1
  406480:	and	w3, w3, #0xfff00fff
  406484:	eor	w3, w3, w2
  406488:	sdiv	w0, w3, w1
  40648c:	msub	w0, w0, w1, w3
  406490:	add	w0, w0, #0x6
  406494:	add	w3, w0, w0, lsl #2
  406498:	lsl	w3, w3, #2
  40649c:	add	w3, w3, #0x1
  4064a0:	and	w3, w3, #0xfff00fff
  4064a4:	eor	w3, w3, w2
  4064a8:	sdiv	w0, w3, w1
  4064ac:	msub	w0, w0, w1, w3
  4064b0:	add	w0, w0, #0x6
  4064b4:	add	w3, w0, w0, lsl #2
  4064b8:	lsl	w3, w3, #2
  4064bc:	add	w3, w3, #0x1
  4064c0:	and	w3, w3, #0xfff00fff
  4064c4:	eor	w3, w3, w2
  4064c8:	sdiv	w0, w3, w1
  4064cc:	msub	w0, w0, w1, w3
  4064d0:	add	w0, w0, #0x6
  4064d4:	add	w3, w0, w0, lsl #2
  4064d8:	lsl	w3, w3, #2
  4064dc:	add	w3, w3, #0x1
  4064e0:	and	w3, w3, #0xfff00fff
  4064e4:	eor	w3, w3, w2
  4064e8:	sdiv	w0, w3, w1
  4064ec:	msub	w0, w0, w1, w3
  4064f0:	add	w0, w0, #0x6
  4064f4:	add	w3, w0, w0, lsl #2
  4064f8:	lsl	w3, w3, #2
  4064fc:	add	w3, w3, #0x1
  406500:	and	w3, w3, #0xfff00fff
  406504:	eor	w3, w3, w2
  406508:	sdiv	w0, w3, w1
  40650c:	msub	w0, w0, w1, w3
  406510:	add	w0, w0, #0x6
  406514:	add	w3, w0, w0, lsl #2
  406518:	lsl	w3, w3, #2
  40651c:	add	w3, w3, #0x1
  406520:	and	w3, w3, #0xfff00fff
  406524:	eor	w3, w3, w2
  406528:	sdiv	w0, w3, w1
  40652c:	msub	w0, w0, w1, w3
  406530:	add	w0, w0, #0x6
  406534:	add	w3, w0, w0, lsl #2
  406538:	lsl	w3, w3, #2
  40653c:	add	w3, w3, #0x1
  406540:	and	w3, w3, #0xfff00fff
  406544:	eor	w3, w3, w2
  406548:	sdiv	w0, w3, w1
  40654c:	msub	w0, w0, w1, w3
  406550:	add	w0, w0, #0x6
  406554:	add	w3, w0, w0, lsl #2
  406558:	lsl	w3, w3, #2
  40655c:	add	w3, w3, #0x1
  406560:	and	w3, w3, #0xfff00fff
  406564:	eor	w3, w3, w2
  406568:	sdiv	w0, w3, w1
  40656c:	msub	w0, w0, w1, w3
  406570:	add	w0, w0, #0x6
  406574:	add	w3, w0, w0, lsl #2
  406578:	lsl	w3, w3, #2
  40657c:	add	w3, w3, #0x1
  406580:	and	w3, w3, #0xfff00fff
  406584:	eor	w3, w3, w2
  406588:	sdiv	w0, w3, w1
  40658c:	msub	w0, w0, w1, w3
  406590:	add	w0, w0, #0x6
  406594:	add	w3, w0, w0, lsl #2
  406598:	lsl	w3, w3, #2
  40659c:	add	w3, w3, #0x1
  4065a0:	and	w3, w3, #0xfff00fff
  4065a4:	eor	w3, w3, w2
  4065a8:	sdiv	w0, w3, w1
  4065ac:	msub	w0, w0, w1, w3
  4065b0:	add	w0, w0, #0x6
  4065b4:	add	w3, w0, w0, lsl #2
  4065b8:	lsl	w3, w3, #2
  4065bc:	add	w3, w3, #0x1
  4065c0:	and	w3, w3, #0xfff00fff
  4065c4:	eor	w3, w3, w2
  4065c8:	sdiv	w0, w3, w1
  4065cc:	msub	w0, w0, w1, w3
  4065d0:	add	w0, w0, #0x6
  4065d4:	add	w3, w0, w0, lsl #2
  4065d8:	lsl	w3, w3, #2
  4065dc:	add	w3, w3, #0x1
  4065e0:	and	w3, w3, #0xfff00fff
  4065e4:	eor	w3, w3, w2
  4065e8:	sdiv	w0, w3, w1
  4065ec:	msub	w0, w0, w1, w3
  4065f0:	add	w0, w0, #0x6
  4065f4:	add	w3, w0, w0, lsl #2
  4065f8:	lsl	w3, w3, #2
  4065fc:	add	w3, w3, #0x1
  406600:	and	w3, w3, #0xfff00fff
  406604:	eor	w3, w3, w2
  406608:	sdiv	w0, w3, w1
  40660c:	msub	w0, w0, w1, w3
  406610:	add	w0, w0, #0x6
  406614:	add	w3, w0, w0, lsl #2
  406618:	lsl	w3, w3, #2
  40661c:	add	w3, w3, #0x1
  406620:	and	w3, w3, #0xfff00fff
  406624:	eor	w3, w3, w2
  406628:	sdiv	w0, w3, w1
  40662c:	msub	w0, w0, w1, w3
  406630:	add	w0, w0, #0x6
  406634:	add	w3, w0, w0, lsl #2
  406638:	lsl	w3, w3, #2
  40663c:	add	w3, w3, #0x1
  406640:	and	w3, w3, #0xfff00fff
  406644:	eor	w3, w3, w2
  406648:	sdiv	w0, w3, w1
  40664c:	msub	w0, w0, w1, w3
  406650:	add	w0, w0, #0x6
  406654:	add	w3, w0, w0, lsl #2
  406658:	lsl	w3, w3, #2
  40665c:	add	w3, w3, #0x1
  406660:	and	w3, w3, #0xfff00fff
  406664:	eor	w3, w3, w2
  406668:	sdiv	w0, w3, w1
  40666c:	msub	w0, w0, w1, w3
  406670:	add	w0, w0, #0x6
  406674:	add	w3, w0, w0, lsl #2
  406678:	lsl	w3, w3, #2
  40667c:	add	w3, w3, #0x1
  406680:	and	w3, w3, #0xfff00fff
  406684:	eor	w3, w3, w2
  406688:	sdiv	w0, w3, w1
  40668c:	msub	w0, w0, w1, w3
  406690:	add	w0, w0, #0x6
  406694:	add	w3, w0, w0, lsl #2
  406698:	lsl	w3, w3, #2
  40669c:	add	w3, w3, #0x1
  4066a0:	and	w3, w3, #0xfff00fff
  4066a4:	eor	w3, w3, w2
  4066a8:	sdiv	w0, w3, w1
  4066ac:	msub	w0, w0, w1, w3
  4066b0:	add	w0, w0, #0x6
  4066b4:	add	w3, w0, w0, lsl #2
  4066b8:	lsl	w3, w3, #2
  4066bc:	add	w3, w3, #0x1
  4066c0:	and	w3, w3, #0xfff00fff
  4066c4:	eor	w3, w3, w2
  4066c8:	sdiv	w0, w3, w1
  4066cc:	msub	w0, w0, w1, w3
  4066d0:	add	w0, w0, #0x6
  4066d4:	add	w3, w0, w0, lsl #2
  4066d8:	lsl	w3, w3, #2
  4066dc:	add	w3, w3, #0x1
  4066e0:	and	w3, w3, #0xfff00fff
  4066e4:	eor	w3, w3, w2
  4066e8:	sdiv	w0, w3, w1
  4066ec:	msub	w0, w0, w1, w3
  4066f0:	add	w0, w0, #0x6
  4066f4:	add	w3, w0, w0, lsl #2
  4066f8:	lsl	w3, w3, #2
  4066fc:	add	w3, w3, #0x1
  406700:	and	w3, w3, #0xfff00fff
  406704:	eor	w3, w3, w2
  406708:	sdiv	w0, w3, w1
  40670c:	msub	w0, w0, w1, w3
  406710:	add	w0, w0, #0x6
  406714:	add	w3, w0, w0, lsl #2
  406718:	lsl	w3, w3, #2
  40671c:	add	w3, w3, #0x1
  406720:	and	w3, w3, #0xfff00fff
  406724:	eor	w3, w3, w2
  406728:	sdiv	w0, w3, w1
  40672c:	msub	w0, w0, w1, w3
  406730:	add	w0, w0, #0x6
  406734:	add	w3, w0, w0, lsl #2
  406738:	lsl	w3, w3, #2
  40673c:	add	w3, w3, #0x1
  406740:	and	w3, w3, #0xfff00fff
  406744:	eor	w3, w3, w2
  406748:	sdiv	w0, w3, w1
  40674c:	msub	w0, w0, w1, w3
  406750:	add	w0, w0, #0x6
  406754:	add	w3, w0, w0, lsl #2
  406758:	lsl	w3, w3, #2
  40675c:	add	w3, w3, #0x1
  406760:	and	w3, w3, #0xfff00fff
  406764:	eor	w3, w3, w2
  406768:	sdiv	w0, w3, w1
  40676c:	msub	w0, w0, w1, w3
  406770:	add	w0, w0, #0x6
  406774:	add	w3, w0, w0, lsl #2
  406778:	lsl	w3, w3, #2
  40677c:	add	w3, w3, #0x1
  406780:	and	w3, w3, #0xfff00fff
  406784:	eor	w3, w3, w2
  406788:	sdiv	w0, w3, w1
  40678c:	msub	w0, w0, w1, w3
  406790:	add	w0, w0, #0x6
  406794:	add	w3, w0, w0, lsl #2
  406798:	lsl	w3, w3, #2
  40679c:	add	w3, w3, #0x1
  4067a0:	and	w3, w3, #0xfff00fff
  4067a4:	eor	w3, w3, w2
  4067a8:	sdiv	w0, w3, w1
  4067ac:	msub	w0, w0, w1, w3
  4067b0:	add	w0, w0, #0x6
  4067b4:	add	w3, w0, w0, lsl #2
  4067b8:	lsl	w3, w3, #2
  4067bc:	add	w3, w3, #0x1
  4067c0:	and	w3, w3, #0xfff00fff
  4067c4:	eor	w3, w3, w2
  4067c8:	sdiv	w0, w3, w1
  4067cc:	msub	w0, w0, w1, w3
  4067d0:	add	w0, w0, #0x6
  4067d4:	add	w3, w0, w0, lsl #2
  4067d8:	lsl	w3, w3, #2
  4067dc:	add	w3, w3, #0x1
  4067e0:	and	w3, w3, #0xfff00fff
  4067e4:	eor	w3, w3, w2
  4067e8:	sdiv	w0, w3, w1
  4067ec:	msub	w0, w0, w1, w3
  4067f0:	add	w0, w0, #0x6
  4067f4:	add	w3, w0, w0, lsl #2
  4067f8:	lsl	w3, w3, #2
  4067fc:	add	w3, w3, #0x1
  406800:	and	w3, w3, #0xfff00fff
  406804:	eor	w3, w3, w2
  406808:	sdiv	w0, w3, w1
  40680c:	msub	w0, w0, w1, w3
  406810:	add	w0, w0, #0x6
  406814:	add	w3, w0, w0, lsl #2
  406818:	lsl	w3, w3, #2
  40681c:	add	w3, w3, #0x1
  406820:	and	w3, w3, #0xfff00fff
  406824:	eor	w3, w3, w2
  406828:	sdiv	w0, w3, w1
  40682c:	msub	w0, w0, w1, w3
  406830:	add	w0, w0, #0x6
  406834:	add	w3, w0, w0, lsl #2
  406838:	lsl	w3, w3, #2
  40683c:	add	w3, w3, #0x1
  406840:	and	w3, w3, #0xfff00fff
  406844:	eor	w3, w3, w2
  406848:	sdiv	w0, w3, w1
  40684c:	msub	w0, w0, w1, w3
  406850:	add	w0, w0, #0x6
  406854:	add	w3, w0, w0, lsl #2
  406858:	lsl	w3, w3, #2
  40685c:	add	w3, w3, #0x1
  406860:	and	w3, w3, #0xfff00fff
  406864:	eor	w3, w3, w2
  406868:	sdiv	w0, w3, w1
  40686c:	msub	w0, w0, w1, w3
  406870:	add	w0, w0, #0x6
  406874:	add	w3, w0, w0, lsl #2
  406878:	lsl	w3, w3, #2
  40687c:	add	w3, w3, #0x1
  406880:	and	w3, w3, #0xfff00fff
  406884:	eor	w3, w3, w2
  406888:	sdiv	w0, w3, w1
  40688c:	msub	w0, w0, w1, w3
  406890:	add	w0, w0, #0x6
  406894:	add	w3, w0, w0, lsl #2
  406898:	lsl	w3, w3, #2
  40689c:	add	w3, w3, #0x1
  4068a0:	and	w3, w3, #0xfff00fff
  4068a4:	eor	w3, w3, w2
  4068a8:	sdiv	w0, w3, w1
  4068ac:	msub	w0, w0, w1, w3
  4068b0:	add	w0, w0, #0x6
  4068b4:	add	w3, w0, w0, lsl #2
  4068b8:	lsl	w3, w3, #2
  4068bc:	add	w3, w3, #0x1
  4068c0:	and	w3, w3, #0xfff00fff
  4068c4:	eor	w3, w3, w2
  4068c8:	sdiv	w0, w3, w1
  4068cc:	msub	w0, w0, w1, w3
  4068d0:	add	w0, w0, #0x6
  4068d4:	add	w3, w0, w0, lsl #2
  4068d8:	lsl	w3, w3, #2
  4068dc:	add	w3, w3, #0x1
  4068e0:	and	w3, w3, #0xfff00fff
  4068e4:	eor	w3, w3, w2
  4068e8:	sdiv	w0, w3, w1
  4068ec:	msub	w0, w0, w1, w3
  4068f0:	add	w0, w0, #0x6
  4068f4:	add	w3, w0, w0, lsl #2
  4068f8:	lsl	w3, w3, #2
  4068fc:	add	w3, w3, #0x1
  406900:	and	w3, w3, #0xfff00fff
  406904:	eor	w3, w3, w2
  406908:	sdiv	w0, w3, w1
  40690c:	msub	w0, w0, w1, w3
  406910:	add	w0, w0, #0x6
  406914:	add	w3, w0, w0, lsl #2
  406918:	lsl	w3, w3, #2
  40691c:	add	w3, w3, #0x1
  406920:	and	w3, w3, #0xfff00fff
  406924:	eor	w3, w3, w2
  406928:	sdiv	w0, w3, w1
  40692c:	msub	w0, w0, w1, w3
  406930:	add	w0, w0, #0x6
  406934:	add	w3, w0, w0, lsl #2
  406938:	lsl	w3, w3, #2
  40693c:	add	w3, w3, #0x1
  406940:	and	w3, w3, #0xfff00fff
  406944:	eor	w3, w3, w2
  406948:	sdiv	w0, w3, w1
  40694c:	msub	w0, w0, w1, w3
  406950:	add	w0, w0, #0x6
  406954:	add	w3, w0, w0, lsl #2
  406958:	lsl	w3, w3, #2
  40695c:	add	w3, w3, #0x1
  406960:	and	w3, w3, #0xfff00fff
  406964:	eor	w3, w3, w2
  406968:	sdiv	w0, w3, w1
  40696c:	msub	w0, w0, w1, w3
  406970:	add	w0, w0, #0x6
  406974:	add	w3, w0, w0, lsl #2
  406978:	lsl	w3, w3, #2
  40697c:	add	w3, w3, #0x1
  406980:	and	w3, w3, #0xfff00fff
  406984:	eor	w3, w3, w2
  406988:	sdiv	w0, w3, w1
  40698c:	msub	w0, w0, w1, w3
  406990:	add	w0, w0, #0x6
  406994:	add	w3, w0, w0, lsl #2
  406998:	lsl	w3, w3, #2
  40699c:	add	w3, w3, #0x1
  4069a0:	and	w3, w3, #0xfff00fff
  4069a4:	eor	w3, w3, w2
  4069a8:	sdiv	w0, w3, w1
  4069ac:	msub	w0, w0, w1, w3
  4069b0:	add	w0, w0, #0x6
  4069b4:	add	w3, w0, w0, lsl #2
  4069b8:	lsl	w3, w3, #2
  4069bc:	add	w3, w3, #0x1
  4069c0:	and	w3, w3, #0xfff00fff
  4069c4:	eor	w3, w3, w2
  4069c8:	sdiv	w0, w3, w1
  4069cc:	msub	w0, w0, w1, w3
  4069d0:	add	w0, w0, #0x6
  4069d4:	add	w3, w0, w0, lsl #2
  4069d8:	lsl	w3, w3, #2
  4069dc:	add	w3, w3, #0x1
  4069e0:	and	w3, w3, #0xfff00fff
  4069e4:	eor	w3, w3, w2
  4069e8:	sdiv	w0, w3, w1
  4069ec:	msub	w0, w0, w1, w3
  4069f0:	add	w0, w0, #0x6
  4069f4:	add	w3, w0, w0, lsl #2
  4069f8:	lsl	w3, w3, #2
  4069fc:	add	w3, w3, #0x1
  406a00:	and	w3, w3, #0xfff00fff
  406a04:	eor	w3, w3, w2
  406a08:	sdiv	w0, w3, w1
  406a0c:	msub	w0, w0, w1, w3
  406a10:	add	w0, w0, #0x6
  406a14:	add	w3, w0, w0, lsl #2
  406a18:	lsl	w3, w3, #2
  406a1c:	add	w3, w3, #0x1
  406a20:	and	w3, w3, #0xfff00fff
  406a24:	eor	w3, w3, w2
  406a28:	sdiv	w0, w3, w1
  406a2c:	msub	w0, w0, w1, w3
  406a30:	add	w0, w0, #0x6
  406a34:	add	w3, w0, w0, lsl #2
  406a38:	lsl	w3, w3, #2
  406a3c:	add	w3, w3, #0x1
  406a40:	and	w3, w3, #0xfff00fff
  406a44:	eor	w3, w3, w2
  406a48:	sdiv	w0, w3, w1
  406a4c:	msub	w0, w0, w1, w3
  406a50:	add	w0, w0, #0x6
  406a54:	add	w3, w0, w0, lsl #2
  406a58:	lsl	w3, w3, #2
  406a5c:	add	w3, w3, #0x1
  406a60:	and	w3, w3, #0xfff00fff
  406a64:	eor	w3, w3, w2
  406a68:	sdiv	w0, w3, w1
  406a6c:	msub	w0, w0, w1, w3
  406a70:	add	w0, w0, #0x6
  406a74:	add	w3, w0, w0, lsl #2
  406a78:	lsl	w3, w3, #2
  406a7c:	add	w3, w3, #0x1
  406a80:	and	w3, w3, #0xfff00fff
  406a84:	eor	w3, w3, w2
  406a88:	sdiv	w0, w3, w1
  406a8c:	msub	w0, w0, w1, w3
  406a90:	add	w0, w0, #0x6
  406a94:	add	w3, w0, w0, lsl #2
  406a98:	lsl	w3, w3, #2
  406a9c:	add	w3, w3, #0x1
  406aa0:	and	w3, w3, #0xfff00fff
  406aa4:	eor	w3, w3, w2
  406aa8:	sdiv	w0, w3, w1
  406aac:	msub	w0, w0, w1, w3
  406ab0:	add	w0, w0, #0x6
  406ab4:	add	w3, w0, w0, lsl #2
  406ab8:	lsl	w3, w3, #2
  406abc:	add	w3, w3, #0x1
  406ac0:	and	w3, w3, #0xfff00fff
  406ac4:	eor	w3, w3, w2
  406ac8:	sdiv	w0, w3, w1
  406acc:	msub	w0, w0, w1, w3
  406ad0:	add	w0, w0, #0x6
  406ad4:	add	w3, w0, w0, lsl #2
  406ad8:	lsl	w3, w3, #2
  406adc:	add	w3, w3, #0x1
  406ae0:	and	w3, w3, #0xfff00fff
  406ae4:	eor	w3, w3, w2
  406ae8:	sdiv	w0, w3, w1
  406aec:	msub	w0, w0, w1, w3
  406af0:	add	w0, w0, #0x6
  406af4:	add	w3, w0, w0, lsl #2
  406af8:	lsl	w3, w3, #2
  406afc:	add	w3, w3, #0x1
  406b00:	and	w3, w3, #0xfff00fff
  406b04:	eor	w3, w3, w2
  406b08:	sdiv	w0, w3, w1
  406b0c:	msub	w0, w0, w1, w3
  406b10:	add	w0, w0, #0x6
  406b14:	add	w3, w0, w0, lsl #2
  406b18:	lsl	w3, w3, #2
  406b1c:	add	w3, w3, #0x1
  406b20:	and	w3, w3, #0xfff00fff
  406b24:	eor	w3, w3, w2
  406b28:	sdiv	w0, w3, w1
  406b2c:	msub	w0, w0, w1, w3
  406b30:	add	w0, w0, #0x6
  406b34:	add	w3, w0, w0, lsl #2
  406b38:	lsl	w3, w3, #2
  406b3c:	add	w3, w3, #0x1
  406b40:	and	w3, w3, #0xfff00fff
  406b44:	eor	w3, w3, w2
  406b48:	sdiv	w0, w3, w1
  406b4c:	msub	w0, w0, w1, w3
  406b50:	add	w0, w0, #0x6
  406b54:	add	w3, w0, w0, lsl #2
  406b58:	lsl	w3, w3, #2
  406b5c:	add	w3, w3, #0x1
  406b60:	and	w3, w3, #0xfff00fff
  406b64:	eor	w3, w3, w2
  406b68:	sdiv	w0, w3, w1
  406b6c:	msub	w0, w0, w1, w3
  406b70:	add	w0, w0, #0x6
  406b74:	add	w3, w0, w0, lsl #2
  406b78:	lsl	w3, w3, #2
  406b7c:	add	w3, w3, #0x1
  406b80:	and	w3, w3, #0xfff00fff
  406b84:	eor	w3, w3, w2
  406b88:	sdiv	w0, w3, w1
  406b8c:	msub	w0, w0, w1, w3
  406b90:	add	w0, w0, #0x6
  406b94:	add	w3, w0, w0, lsl #2
  406b98:	lsl	w3, w3, #2
  406b9c:	add	w3, w3, #0x1
  406ba0:	and	w3, w3, #0xfff00fff
  406ba4:	eor	w3, w3, w2
  406ba8:	sdiv	w0, w3, w1
  406bac:	msub	w0, w0, w1, w3
  406bb0:	add	w0, w0, #0x6
  406bb4:	add	w3, w0, w0, lsl #2
  406bb8:	lsl	w3, w3, #2
  406bbc:	add	w3, w3, #0x1
  406bc0:	and	w3, w3, #0xfff00fff
  406bc4:	eor	w3, w3, w2
  406bc8:	sdiv	w0, w3, w1
  406bcc:	msub	w0, w0, w1, w3
  406bd0:	add	w0, w0, #0x6
  406bd4:	add	w3, w0, w0, lsl #2
  406bd8:	lsl	w3, w3, #2
  406bdc:	add	w3, w3, #0x1
  406be0:	and	w3, w3, #0xfff00fff
  406be4:	eor	w3, w3, w2
  406be8:	sdiv	w0, w3, w1
  406bec:	msub	w0, w0, w1, w3
  406bf0:	add	w0, w0, #0x6
  406bf4:	add	w3, w0, w0, lsl #2
  406bf8:	lsl	w3, w3, #2
  406bfc:	add	w3, w3, #0x1
  406c00:	and	w3, w3, #0xfff00fff
  406c04:	eor	w3, w3, w2
  406c08:	sdiv	w0, w3, w1
  406c0c:	msub	w0, w0, w1, w3
  406c10:	add	w0, w0, #0x6
  406c14:	add	w3, w0, w0, lsl #2
  406c18:	lsl	w3, w3, #2
  406c1c:	add	w3, w3, #0x1
  406c20:	and	w3, w3, #0xfff00fff
  406c24:	eor	w3, w3, w2
  406c28:	sdiv	w0, w3, w1
  406c2c:	msub	w0, w0, w1, w3
  406c30:	add	w0, w0, #0x6
  406c34:	add	w3, w0, w0, lsl #2
  406c38:	lsl	w3, w3, #2
  406c3c:	add	w3, w3, #0x1
  406c40:	and	w3, w3, #0xfff00fff
  406c44:	eor	w3, w3, w2
  406c48:	sdiv	w0, w3, w1
  406c4c:	msub	w0, w0, w1, w3
  406c50:	add	w0, w0, #0x6
  406c54:	add	w3, w0, w0, lsl #2
  406c58:	lsl	w3, w3, #2
  406c5c:	add	w3, w3, #0x1
  406c60:	and	w3, w3, #0xfff00fff
  406c64:	eor	w3, w3, w2
  406c68:	sdiv	w0, w3, w1
  406c6c:	msub	w0, w0, w1, w3
  406c70:	add	w0, w0, #0x6
  406c74:	add	w3, w0, w0, lsl #2
  406c78:	lsl	w3, w3, #2
  406c7c:	add	w3, w3, #0x1
  406c80:	and	w3, w3, #0xfff00fff
  406c84:	eor	w3, w3, w2
  406c88:	sdiv	w0, w3, w1
  406c8c:	msub	w0, w0, w1, w3
  406c90:	add	w0, w0, #0x6
  406c94:	add	w3, w0, w0, lsl #2
  406c98:	lsl	w3, w3, #2
  406c9c:	add	w3, w3, #0x1
  406ca0:	and	w3, w3, #0xfff00fff
  406ca4:	eor	w3, w3, w2
  406ca8:	sdiv	w0, w3, w1
  406cac:	msub	w0, w0, w1, w3
  406cb0:	add	w0, w0, #0x6
  406cb4:	add	w3, w0, w0, lsl #2
  406cb8:	lsl	w3, w3, #2
  406cbc:	add	w3, w3, #0x1
  406cc0:	and	w3, w3, #0xfff00fff
  406cc4:	eor	w3, w3, w2
  406cc8:	sdiv	w0, w3, w1
  406ccc:	msub	w0, w0, w1, w3
  406cd0:	add	w0, w0, #0x6
  406cd4:	add	w3, w0, w0, lsl #2
  406cd8:	lsl	w3, w3, #2
  406cdc:	add	w3, w3, #0x1
  406ce0:	and	w3, w3, #0xfff00fff
  406ce4:	eor	w3, w3, w2
  406ce8:	sdiv	w0, w3, w1
  406cec:	msub	w0, w0, w1, w3
  406cf0:	add	w0, w0, #0x6
  406cf4:	add	w3, w0, w0, lsl #2
  406cf8:	lsl	w3, w3, #2
  406cfc:	add	w3, w3, #0x1
  406d00:	and	w3, w3, #0xfff00fff
  406d04:	eor	w3, w3, w2
  406d08:	sdiv	w0, w3, w1
  406d0c:	msub	w0, w0, w1, w3
  406d10:	add	w0, w0, #0x6
  406d14:	add	w3, w0, w0, lsl #2
  406d18:	lsl	w3, w3, #2
  406d1c:	add	w3, w3, #0x1
  406d20:	and	w3, w3, #0xfff00fff
  406d24:	eor	w3, w3, w2
  406d28:	sdiv	w0, w3, w1
  406d2c:	msub	w0, w0, w1, w3
  406d30:	add	w0, w0, #0x6
  406d34:	add	w3, w0, w0, lsl #2
  406d38:	lsl	w3, w3, #2
  406d3c:	add	w3, w3, #0x1
  406d40:	and	w3, w3, #0xfff00fff
  406d44:	eor	w3, w3, w2
  406d48:	sdiv	w0, w3, w1
  406d4c:	msub	w0, w0, w1, w3
  406d50:	add	w0, w0, #0x6
  406d54:	add	w3, w0, w0, lsl #2
  406d58:	lsl	w3, w3, #2
  406d5c:	add	w3, w3, #0x1
  406d60:	and	w3, w3, #0xfff00fff
  406d64:	eor	w3, w3, w2
  406d68:	sdiv	w0, w3, w1
  406d6c:	msub	w0, w0, w1, w3
  406d70:	add	w0, w0, #0x6
  406d74:	add	w3, w0, w0, lsl #2
  406d78:	lsl	w3, w3, #2
  406d7c:	add	w3, w3, #0x1
  406d80:	and	w3, w3, #0xfff00fff
  406d84:	eor	w3, w3, w2
  406d88:	sdiv	w0, w3, w1
  406d8c:	msub	w0, w0, w1, w3
  406d90:	add	w0, w0, #0x6
  406d94:	add	w3, w0, w0, lsl #2
  406d98:	lsl	w3, w3, #2
  406d9c:	add	w3, w3, #0x1
  406da0:	and	w3, w3, #0xfff00fff
  406da4:	eor	w3, w3, w2
  406da8:	sdiv	w0, w3, w1
  406dac:	msub	w0, w0, w1, w3
  406db0:	add	w0, w0, #0x6
  406db4:	add	w3, w0, w0, lsl #2
  406db8:	lsl	w3, w3, #2
  406dbc:	add	w3, w3, #0x1
  406dc0:	and	w3, w3, #0xfff00fff
  406dc4:	eor	w3, w3, w2
  406dc8:	sdiv	w0, w3, w1
  406dcc:	msub	w0, w0, w1, w3
  406dd0:	add	w0, w0, #0x6
  406dd4:	add	w3, w0, w0, lsl #2
  406dd8:	lsl	w3, w3, #2
  406ddc:	add	w3, w3, #0x1
  406de0:	and	w3, w3, #0xfff00fff
  406de4:	eor	w3, w3, w2
  406de8:	sdiv	w0, w3, w1
  406dec:	msub	w0, w0, w1, w3
  406df0:	add	w0, w0, #0x6
  406df4:	add	w3, w0, w0, lsl #2
  406df8:	lsl	w3, w3, #2
  406dfc:	add	w3, w3, #0x1
  406e00:	and	w3, w3, #0xfff00fff
  406e04:	eor	w3, w3, w2
  406e08:	sdiv	w0, w3, w1
  406e0c:	msub	w0, w0, w1, w3
  406e10:	add	w0, w0, #0x6
  406e14:	add	w3, w0, w0, lsl #2
  406e18:	lsl	w3, w3, #2
  406e1c:	add	w3, w3, #0x1
  406e20:	and	w3, w3, #0xfff00fff
  406e24:	eor	w3, w3, w2
  406e28:	sdiv	w0, w3, w1
  406e2c:	msub	w0, w0, w1, w3
  406e30:	add	w0, w0, #0x6
  406e34:	add	w3, w0, w0, lsl #2
  406e38:	lsl	w3, w3, #2
  406e3c:	add	w3, w3, #0x1
  406e40:	and	w3, w3, #0xfff00fff
  406e44:	eor	w3, w3, w2
  406e48:	sdiv	w0, w3, w1
  406e4c:	msub	w0, w0, w1, w3
  406e50:	add	w0, w0, #0x6
  406e54:	add	w3, w0, w0, lsl #2
  406e58:	lsl	w3, w3, #2
  406e5c:	add	w3, w3, #0x1
  406e60:	and	w3, w3, #0xfff00fff
  406e64:	eor	w3, w3, w2
  406e68:	sdiv	w0, w3, w1
  406e6c:	msub	w0, w0, w1, w3
  406e70:	add	w0, w0, #0x6
  406e74:	add	w3, w0, w0, lsl #2
  406e78:	lsl	w3, w3, #2
  406e7c:	add	w3, w3, #0x1
  406e80:	and	w3, w3, #0xfff00fff
  406e84:	eor	w3, w3, w2
  406e88:	sdiv	w0, w3, w1
  406e8c:	msub	w0, w0, w1, w3
  406e90:	add	w0, w0, #0x6
  406e94:	add	w3, w0, w0, lsl #2
  406e98:	lsl	w3, w3, #2
  406e9c:	add	w3, w3, #0x1
  406ea0:	and	w3, w3, #0xfff00fff
  406ea4:	eor	w3, w3, w2
  406ea8:	sdiv	w0, w3, w1
  406eac:	msub	w0, w0, w1, w3
  406eb0:	add	w0, w0, #0x6
  406eb4:	add	w3, w0, w0, lsl #2
  406eb8:	lsl	w3, w3, #2
  406ebc:	add	w3, w3, #0x1
  406ec0:	and	w3, w3, #0xfff00fff
  406ec4:	eor	w3, w3, w2
  406ec8:	sdiv	w0, w3, w1
  406ecc:	msub	w0, w0, w1, w3
  406ed0:	add	w0, w0, #0x6
  406ed4:	add	w3, w0, w0, lsl #2
  406ed8:	lsl	w3, w3, #2
  406edc:	add	w3, w3, #0x1
  406ee0:	and	w3, w3, #0xfff00fff
  406ee4:	eor	w3, w3, w2
  406ee8:	sdiv	w0, w3, w1
  406eec:	msub	w0, w0, w1, w3
  406ef0:	add	w0, w0, #0x6
  406ef4:	add	w3, w0, w0, lsl #2
  406ef8:	lsl	w3, w3, #2
  406efc:	add	w3, w3, #0x1
  406f00:	and	w3, w3, #0xfff00fff
  406f04:	eor	w3, w3, w2
  406f08:	sdiv	w0, w3, w1
  406f0c:	msub	w0, w0, w1, w3
  406f10:	add	w0, w0, #0x6
  406f14:	add	w3, w0, w0, lsl #2
  406f18:	lsl	w3, w3, #2
  406f1c:	add	w3, w3, #0x1
  406f20:	and	w3, w3, #0xfff00fff
  406f24:	eor	w3, w3, w2
  406f28:	sdiv	w0, w3, w1
  406f2c:	msub	w0, w0, w1, w3
  406f30:	add	w0, w0, #0x6
  406f34:	add	w3, w0, w0, lsl #2
  406f38:	lsl	w3, w3, #2
  406f3c:	add	w3, w3, #0x1
  406f40:	and	w3, w3, #0xfff00fff
  406f44:	eor	w3, w3, w2
  406f48:	sdiv	w0, w3, w1
  406f4c:	msub	w0, w0, w1, w3
  406f50:	add	w0, w0, #0x6
  406f54:	add	w3, w0, w0, lsl #2
  406f58:	lsl	w3, w3, #2
  406f5c:	add	w3, w3, #0x1
  406f60:	and	w3, w3, #0xfff00fff
  406f64:	eor	w3, w3, w2
  406f68:	sdiv	w0, w3, w1
  406f6c:	msub	w0, w0, w1, w3
  406f70:	add	w0, w0, #0x6
  406f74:	add	w3, w0, w0, lsl #2
  406f78:	lsl	w3, w3, #2
  406f7c:	add	w3, w3, #0x1
  406f80:	and	w3, w3, #0xfff00fff
  406f84:	eor	w3, w3, w2
  406f88:	sdiv	w0, w3, w1
  406f8c:	msub	w0, w0, w1, w3
  406f90:	add	w0, w0, #0x6
  406f94:	add	w3, w0, w0, lsl #2
  406f98:	lsl	w3, w3, #2
  406f9c:	add	w3, w3, #0x1
  406fa0:	and	w3, w3, #0xfff00fff
  406fa4:	eor	w3, w3, w2
  406fa8:	sdiv	w0, w3, w1
  406fac:	msub	w0, w0, w1, w3
  406fb0:	add	w0, w0, #0x6
  406fb4:	add	w3, w0, w0, lsl #2
  406fb8:	lsl	w3, w3, #2
  406fbc:	add	w3, w3, #0x1
  406fc0:	and	w3, w3, #0xfff00fff
  406fc4:	eor	w3, w3, w2
  406fc8:	sdiv	w0, w3, w1
  406fcc:	msub	w0, w0, w1, w3
  406fd0:	add	w0, w0, #0x6
  406fd4:	add	w3, w0, w0, lsl #2
  406fd8:	lsl	w3, w3, #2
  406fdc:	add	w3, w3, #0x1
  406fe0:	and	w3, w3, #0xfff00fff
  406fe4:	eor	w3, w3, w2
  406fe8:	sdiv	w0, w3, w1
  406fec:	msub	w0, w0, w1, w3
  406ff0:	add	w0, w0, #0x6
  406ff4:	add	w3, w0, w0, lsl #2
  406ff8:	lsl	w3, w3, #2
  406ffc:	add	w3, w3, #0x1
  407000:	and	w3, w3, #0xfff00fff
  407004:	eor	w3, w3, w2
  407008:	sdiv	w0, w3, w1
  40700c:	msub	w0, w0, w1, w3
  407010:	add	w0, w0, #0x6
  407014:	add	w3, w0, w0, lsl #2
  407018:	lsl	w3, w3, #2
  40701c:	add	w3, w3, #0x1
  407020:	and	w3, w3, #0xfff00fff
  407024:	eor	w3, w3, w2
  407028:	sdiv	w0, w3, w1
  40702c:	msub	w0, w0, w1, w3
  407030:	add	w0, w0, #0x6
  407034:	add	w3, w0, w0, lsl #2
  407038:	lsl	w3, w3, #2
  40703c:	add	w3, w3, #0x1
  407040:	and	w3, w3, #0xfff00fff
  407044:	eor	w3, w3, w2
  407048:	sdiv	w0, w3, w1
  40704c:	msub	w0, w0, w1, w3
  407050:	add	w0, w0, #0x6
  407054:	add	w3, w0, w0, lsl #2
  407058:	lsl	w3, w3, #2
  40705c:	add	w3, w3, #0x1
  407060:	and	w3, w3, #0xfff00fff
  407064:	eor	w3, w3, w2
  407068:	sdiv	w0, w3, w1
  40706c:	msub	w0, w0, w1, w3
  407070:	add	w0, w0, #0x6
  407074:	add	w3, w0, w0, lsl #2
  407078:	lsl	w3, w3, #2
  40707c:	add	w3, w3, #0x1
  407080:	and	w3, w3, #0xfff00fff
  407084:	eor	w3, w3, w2
  407088:	sdiv	w0, w3, w1
  40708c:	msub	w0, w0, w1, w3
  407090:	add	w0, w0, #0x6
  407094:	add	w3, w0, w0, lsl #2
  407098:	lsl	w3, w3, #2
  40709c:	add	w3, w3, #0x1
  4070a0:	and	w3, w3, #0xfff00fff
  4070a4:	eor	w3, w3, w2
  4070a8:	sdiv	w0, w3, w1
  4070ac:	msub	w0, w0, w1, w3
  4070b0:	add	w0, w0, #0x6
  4070b4:	add	w3, w0, w0, lsl #2
  4070b8:	lsl	w3, w3, #2
  4070bc:	add	w3, w3, #0x1
  4070c0:	and	w3, w3, #0xfff00fff
  4070c4:	eor	w3, w3, w2
  4070c8:	sdiv	w0, w3, w1
  4070cc:	msub	w0, w0, w1, w3
  4070d0:	add	w0, w0, #0x6
  4070d4:	add	w3, w0, w0, lsl #2
  4070d8:	lsl	w3, w3, #2
  4070dc:	add	w3, w3, #0x1
  4070e0:	and	w3, w3, #0xfff00fff
  4070e4:	eor	w3, w3, w2
  4070e8:	sdiv	w0, w3, w1
  4070ec:	msub	w0, w0, w1, w3
  4070f0:	add	w0, w0, #0x6
  4070f4:	add	w3, w0, w0, lsl #2
  4070f8:	lsl	w3, w3, #2
  4070fc:	add	w3, w3, #0x1
  407100:	and	w3, w3, #0xfff00fff
  407104:	eor	w3, w3, w2
  407108:	sdiv	w0, w3, w1
  40710c:	msub	w0, w0, w1, w3
  407110:	add	w0, w0, #0x6
  407114:	add	w3, w0, w0, lsl #2
  407118:	lsl	w3, w3, #2
  40711c:	add	w3, w3, #0x1
  407120:	and	w3, w3, #0xfff00fff
  407124:	eor	w3, w3, w2
  407128:	sdiv	w0, w3, w1
  40712c:	msub	w0, w0, w1, w3
  407130:	add	w0, w0, #0x6
  407134:	add	w3, w0, w0, lsl #2
  407138:	lsl	w3, w3, #2
  40713c:	add	w3, w3, #0x1
  407140:	and	w3, w3, #0xfff00fff
  407144:	eor	w3, w3, w2
  407148:	sdiv	w0, w3, w1
  40714c:	msub	w0, w0, w1, w3
  407150:	add	w0, w0, #0x6
  407154:	add	w3, w0, w0, lsl #2
  407158:	lsl	w3, w3, #2
  40715c:	add	w3, w3, #0x1
  407160:	and	w3, w3, #0xfff00fff
  407164:	eor	w3, w3, w2
  407168:	sdiv	w0, w3, w1
  40716c:	msub	w0, w0, w1, w3
  407170:	add	w0, w0, #0x6
  407174:	add	w3, w0, w0, lsl #2
  407178:	lsl	w3, w3, #2
  40717c:	add	w3, w3, #0x1
  407180:	and	w3, w3, #0xfff00fff
  407184:	eor	w3, w3, w2
  407188:	sdiv	w0, w3, w1
  40718c:	msub	w0, w0, w1, w3
  407190:	add	w0, w0, #0x6
  407194:	add	w3, w0, w0, lsl #2
  407198:	lsl	w3, w3, #2
  40719c:	add	w3, w3, #0x1
  4071a0:	and	w3, w3, #0xfff00fff
  4071a4:	eor	w3, w3, w2
  4071a8:	sdiv	w0, w3, w1
  4071ac:	msub	w0, w0, w1, w3
  4071b0:	add	w0, w0, #0x6
  4071b4:	add	w3, w0, w0, lsl #2
  4071b8:	lsl	w3, w3, #2
  4071bc:	add	w3, w3, #0x1
  4071c0:	and	w3, w3, #0xfff00fff
  4071c4:	eor	w3, w3, w2
  4071c8:	sdiv	w0, w3, w1
  4071cc:	msub	w0, w0, w1, w3
  4071d0:	add	w0, w0, #0x6
  4071d4:	add	w3, w0, w0, lsl #2
  4071d8:	lsl	w3, w3, #2
  4071dc:	add	w3, w3, #0x1
  4071e0:	and	w3, w3, #0xfff00fff
  4071e4:	eor	w3, w3, w2
  4071e8:	sdiv	w0, w3, w1
  4071ec:	msub	w0, w0, w1, w3
  4071f0:	add	w0, w0, #0x6
  4071f4:	add	w3, w0, w0, lsl #2
  4071f8:	lsl	w3, w3, #2
  4071fc:	add	w3, w3, #0x1
  407200:	and	w3, w3, #0xfff00fff
  407204:	eor	w3, w3, w2
  407208:	sdiv	w0, w3, w1
  40720c:	msub	w0, w0, w1, w3
  407210:	add	w0, w0, #0x6
  407214:	add	w3, w0, w0, lsl #2
  407218:	lsl	w3, w3, #2
  40721c:	add	w3, w3, #0x1
  407220:	and	w3, w3, #0xfff00fff
  407224:	eor	w3, w3, w2
  407228:	sdiv	w0, w3, w1
  40722c:	msub	w0, w0, w1, w3
  407230:	add	w0, w0, #0x6
  407234:	add	w3, w0, w0, lsl #2
  407238:	lsl	w3, w3, #2
  40723c:	add	w3, w3, #0x1
  407240:	and	w3, w3, #0xfff00fff
  407244:	eor	w3, w3, w2
  407248:	sdiv	w0, w3, w1
  40724c:	msub	w0, w0, w1, w3
  407250:	add	w0, w0, #0x6
  407254:	add	w3, w0, w0, lsl #2
  407258:	lsl	w3, w3, #2
  40725c:	add	w3, w3, #0x1
  407260:	and	w3, w3, #0xfff00fff
  407264:	eor	w3, w3, w2
  407268:	sdiv	w0, w3, w1
  40726c:	msub	w0, w0, w1, w3
  407270:	add	w0, w0, #0x6
  407274:	add	w3, w0, w0, lsl #2
  407278:	lsl	w3, w3, #2
  40727c:	add	w3, w3, #0x1
  407280:	and	w3, w3, #0xfff00fff
  407284:	eor	w3, w3, w2
  407288:	sdiv	w0, w3, w1
  40728c:	msub	w0, w0, w1, w3
  407290:	add	w0, w0, #0x6
  407294:	add	w3, w0, w0, lsl #2
  407298:	lsl	w3, w3, #2
  40729c:	add	w3, w3, #0x1
  4072a0:	and	w3, w3, #0xfff00fff
  4072a4:	eor	w3, w3, w2
  4072a8:	sdiv	w0, w3, w1
  4072ac:	msub	w0, w0, w1, w3
  4072b0:	add	w0, w0, #0x6
  4072b4:	add	w3, w0, w0, lsl #2
  4072b8:	lsl	w3, w3, #2
  4072bc:	add	w3, w3, #0x1
  4072c0:	and	w3, w3, #0xfff00fff
  4072c4:	eor	w3, w3, w2
  4072c8:	sdiv	w0, w3, w1
  4072cc:	msub	w0, w0, w1, w3
  4072d0:	add	w0, w0, #0x6
  4072d4:	add	w3, w0, w0, lsl #2
  4072d8:	lsl	w3, w3, #2
  4072dc:	add	w3, w3, #0x1
  4072e0:	and	w3, w3, #0xfff00fff
  4072e4:	eor	w3, w3, w2
  4072e8:	sdiv	w0, w3, w1
  4072ec:	msub	w0, w0, w1, w3
  4072f0:	add	w0, w0, #0x6
  4072f4:	add	w3, w0, w0, lsl #2
  4072f8:	lsl	w3, w3, #2
  4072fc:	add	w3, w3, #0x1
  407300:	and	w3, w3, #0xfff00fff
  407304:	eor	w3, w3, w2
  407308:	sdiv	w0, w3, w1
  40730c:	msub	w0, w0, w1, w3
  407310:	add	w0, w0, #0x6
  407314:	add	w3, w0, w0, lsl #2
  407318:	lsl	w3, w3, #2
  40731c:	add	w3, w3, #0x1
  407320:	and	w3, w3, #0xfff00fff
  407324:	eor	w3, w3, w2
  407328:	sdiv	w0, w3, w1
  40732c:	msub	w0, w0, w1, w3
  407330:	add	w0, w0, #0x6
  407334:	add	w3, w0, w0, lsl #2
  407338:	lsl	w3, w3, #2
  40733c:	add	w3, w3, #0x1
  407340:	and	w3, w3, #0xfff00fff
  407344:	eor	w3, w3, w2
  407348:	sdiv	w0, w3, w1
  40734c:	msub	w0, w0, w1, w3
  407350:	add	w0, w0, #0x6
  407354:	add	w3, w0, w0, lsl #2
  407358:	lsl	w3, w3, #2
  40735c:	add	w3, w3, #0x1
  407360:	and	w3, w3, #0xfff00fff
  407364:	eor	w3, w3, w2
  407368:	sdiv	w0, w3, w1
  40736c:	msub	w0, w0, w1, w3
  407370:	add	w0, w0, #0x6
  407374:	add	w3, w0, w0, lsl #2
  407378:	lsl	w3, w3, #2
  40737c:	add	w3, w3, #0x1
  407380:	and	w3, w3, #0xfff00fff
  407384:	eor	w3, w3, w2
  407388:	sdiv	w0, w3, w1
  40738c:	msub	w0, w0, w1, w3
  407390:	add	w0, w0, #0x6
  407394:	add	w3, w0, w0, lsl #2
  407398:	lsl	w3, w3, #2
  40739c:	add	w3, w3, #0x1
  4073a0:	and	w3, w3, #0xfff00fff
  4073a4:	eor	w3, w3, w2
  4073a8:	sdiv	w0, w3, w1
  4073ac:	msub	w0, w0, w1, w3
  4073b0:	add	w0, w0, #0x6
  4073b4:	add	w3, w0, w0, lsl #2
  4073b8:	lsl	w3, w3, #2
  4073bc:	add	w3, w3, #0x1
  4073c0:	and	w3, w3, #0xfff00fff
  4073c4:	eor	w3, w3, w2
  4073c8:	sdiv	w0, w3, w1
  4073cc:	msub	w0, w0, w1, w3
  4073d0:	add	w0, w0, #0x6
  4073d4:	add	w3, w0, w0, lsl #2
  4073d8:	lsl	w3, w3, #2
  4073dc:	add	w3, w3, #0x1
  4073e0:	and	w3, w3, #0xfff00fff
  4073e4:	eor	w3, w3, w2
  4073e8:	sdiv	w0, w3, w1
  4073ec:	msub	w0, w0, w1, w3
  4073f0:	add	w0, w0, #0x6
  4073f4:	add	w3, w0, w0, lsl #2
  4073f8:	lsl	w3, w3, #2
  4073fc:	add	w3, w3, #0x1
  407400:	and	w3, w3, #0xfff00fff
  407404:	eor	w3, w3, w2
  407408:	sdiv	w0, w3, w1
  40740c:	msub	w0, w0, w1, w3
  407410:	add	w0, w0, #0x6
  407414:	add	w3, w0, w0, lsl #2
  407418:	lsl	w3, w3, #2
  40741c:	add	w3, w3, #0x1
  407420:	and	w3, w3, #0xfff00fff
  407424:	eor	w3, w3, w2
  407428:	sdiv	w0, w3, w1
  40742c:	msub	w0, w0, w1, w3
  407430:	add	w0, w0, #0x6
  407434:	add	w3, w0, w0, lsl #2
  407438:	lsl	w3, w3, #2
  40743c:	add	w3, w3, #0x1
  407440:	and	w3, w3, #0xfff00fff
  407444:	eor	w3, w3, w2
  407448:	sdiv	w0, w3, w1
  40744c:	msub	w0, w0, w1, w3
  407450:	add	w0, w0, #0x6
  407454:	add	w3, w0, w0, lsl #2
  407458:	lsl	w3, w3, #2
  40745c:	add	w3, w3, #0x1
  407460:	and	w3, w3, #0xfff00fff
  407464:	eor	w3, w3, w2
  407468:	sdiv	w0, w3, w1
  40746c:	msub	w0, w0, w1, w3
  407470:	add	w0, w0, #0x6
  407474:	add	w3, w0, w0, lsl #2
  407478:	lsl	w3, w3, #2
  40747c:	add	w3, w3, #0x1
  407480:	and	w3, w3, #0xfff00fff
  407484:	eor	w3, w3, w2
  407488:	sdiv	w0, w3, w1
  40748c:	msub	w0, w0, w1, w3
  407490:	add	w0, w0, #0x6
  407494:	add	w3, w0, w0, lsl #2
  407498:	lsl	w3, w3, #2
  40749c:	add	w3, w3, #0x1
  4074a0:	and	w3, w3, #0xfff00fff
  4074a4:	eor	w3, w3, w2
  4074a8:	sdiv	w0, w3, w1
  4074ac:	msub	w0, w0, w1, w3
  4074b0:	add	w0, w0, #0x6
  4074b4:	add	w3, w0, w0, lsl #2
  4074b8:	lsl	w3, w3, #2
  4074bc:	add	w3, w3, #0x1
  4074c0:	and	w3, w3, #0xfff00fff
  4074c4:	eor	w3, w3, w2
  4074c8:	sdiv	w0, w3, w1
  4074cc:	msub	w0, w0, w1, w3
  4074d0:	add	w0, w0, #0x6
  4074d4:	add	w3, w0, w0, lsl #2
  4074d8:	lsl	w3, w3, #2
  4074dc:	add	w3, w3, #0x1
  4074e0:	and	w3, w3, #0xfff00fff
  4074e4:	eor	w3, w3, w2
  4074e8:	sdiv	w0, w3, w1
  4074ec:	msub	w0, w0, w1, w3
  4074f0:	add	w0, w0, #0x6
  4074f4:	add	w3, w0, w0, lsl #2
  4074f8:	lsl	w3, w3, #2
  4074fc:	add	w3, w3, #0x1
  407500:	and	w3, w3, #0xfff00fff
  407504:	eor	w3, w3, w2
  407508:	sdiv	w0, w3, w1
  40750c:	msub	w0, w0, w1, w3
  407510:	add	w0, w0, #0x6
  407514:	add	w3, w0, w0, lsl #2
  407518:	lsl	w3, w3, #2
  40751c:	add	w3, w3, #0x1
  407520:	and	w3, w3, #0xfff00fff
  407524:	eor	w3, w3, w2
  407528:	sdiv	w0, w3, w1
  40752c:	msub	w0, w0, w1, w3
  407530:	add	w0, w0, #0x6
  407534:	add	w3, w0, w0, lsl #2
  407538:	lsl	w3, w3, #2
  40753c:	add	w3, w3, #0x1
  407540:	and	w3, w3, #0xfff00fff
  407544:	eor	w3, w3, w2
  407548:	sdiv	w0, w3, w1
  40754c:	msub	w0, w0, w1, w3
  407550:	add	w0, w0, #0x6
  407554:	add	w3, w0, w0, lsl #2
  407558:	lsl	w3, w3, #2
  40755c:	add	w3, w3, #0x1
  407560:	and	w3, w3, #0xfff00fff
  407564:	eor	w3, w3, w2
  407568:	sdiv	w0, w3, w1
  40756c:	msub	w0, w0, w1, w3
  407570:	add	w0, w0, #0x6
  407574:	add	w3, w0, w0, lsl #2
  407578:	lsl	w3, w3, #2
  40757c:	add	w3, w3, #0x1
  407580:	and	w3, w3, #0xfff00fff
  407584:	eor	w3, w3, w2
  407588:	sdiv	w0, w3, w1
  40758c:	msub	w0, w0, w1, w3
  407590:	add	w0, w0, #0x6
  407594:	add	w3, w0, w0, lsl #2
  407598:	lsl	w3, w3, #2
  40759c:	add	w3, w3, #0x1
  4075a0:	and	w3, w3, #0xfff00fff
  4075a4:	eor	w3, w3, w2
  4075a8:	sdiv	w0, w3, w1
  4075ac:	msub	w0, w0, w1, w3
  4075b0:	add	w0, w0, #0x6
  4075b4:	add	w3, w0, w0, lsl #2
  4075b8:	lsl	w3, w3, #2
  4075bc:	add	w3, w3, #0x1
  4075c0:	and	w3, w3, #0xfff00fff
  4075c4:	eor	w3, w3, w2
  4075c8:	sdiv	w0, w3, w1
  4075cc:	msub	w0, w0, w1, w3
  4075d0:	add	w0, w0, #0x6
  4075d4:	add	w3, w0, w0, lsl #2
  4075d8:	lsl	w3, w3, #2
  4075dc:	add	w3, w3, #0x1
  4075e0:	and	w3, w3, #0xfff00fff
  4075e4:	eor	w3, w3, w2
  4075e8:	sdiv	w0, w3, w1
  4075ec:	msub	w0, w0, w1, w3
  4075f0:	add	w0, w0, #0x6
  4075f4:	add	w3, w0, w0, lsl #2
  4075f8:	lsl	w3, w3, #2
  4075fc:	add	w3, w3, #0x1
  407600:	and	w3, w3, #0xfff00fff
  407604:	eor	w3, w3, w2
  407608:	sdiv	w0, w3, w1
  40760c:	msub	w0, w0, w1, w3
  407610:	add	w0, w0, #0x6
  407614:	add	w3, w0, w0, lsl #2
  407618:	lsl	w3, w3, #2
  40761c:	add	w3, w3, #0x1
  407620:	and	w3, w3, #0xfff00fff
  407624:	eor	w3, w3, w2
  407628:	sdiv	w0, w3, w1
  40762c:	msub	w0, w0, w1, w3
  407630:	add	w0, w0, #0x6
  407634:	add	w3, w0, w0, lsl #2
  407638:	lsl	w3, w3, #2
  40763c:	add	w3, w3, #0x1
  407640:	and	w3, w3, #0xfff00fff
  407644:	eor	w3, w3, w2
  407648:	sdiv	w0, w3, w1
  40764c:	msub	w0, w0, w1, w3
  407650:	add	w0, w0, #0x6
  407654:	add	w3, w0, w0, lsl #2
  407658:	lsl	w3, w3, #2
  40765c:	add	w3, w3, #0x1
  407660:	and	w3, w3, #0xfff00fff
  407664:	eor	w3, w3, w2
  407668:	sdiv	w0, w3, w1
  40766c:	msub	w0, w0, w1, w3
  407670:	add	w0, w0, #0x6
  407674:	add	w3, w0, w0, lsl #2
  407678:	lsl	w3, w3, #2
  40767c:	add	w3, w3, #0x1
  407680:	and	w3, w3, #0xfff00fff
  407684:	eor	w3, w3, w2
  407688:	sdiv	w0, w3, w1
  40768c:	msub	w0, w0, w1, w3
  407690:	add	w0, w0, #0x6
  407694:	add	w3, w0, w0, lsl #2
  407698:	lsl	w3, w3, #2
  40769c:	add	w3, w3, #0x1
  4076a0:	and	w3, w3, #0xfff00fff
  4076a4:	eor	w3, w3, w2
  4076a8:	sdiv	w0, w3, w1
  4076ac:	msub	w0, w0, w1, w3
  4076b0:	add	w0, w0, #0x6
  4076b4:	add	w3, w0, w0, lsl #2
  4076b8:	lsl	w3, w3, #2
  4076bc:	add	w3, w3, #0x1
  4076c0:	and	w3, w3, #0xfff00fff
  4076c4:	eor	w3, w3, w2
  4076c8:	sdiv	w0, w3, w1
  4076cc:	msub	w0, w0, w1, w3
  4076d0:	add	w0, w0, #0x6
  4076d4:	add	w3, w0, w0, lsl #2
  4076d8:	lsl	w3, w3, #2
  4076dc:	add	w3, w3, #0x1
  4076e0:	and	w3, w3, #0xfff00fff
  4076e4:	eor	w3, w3, w2
  4076e8:	sdiv	w0, w3, w1
  4076ec:	msub	w0, w0, w1, w3
  4076f0:	add	w0, w0, #0x6
  4076f4:	add	w3, w0, w0, lsl #2
  4076f8:	lsl	w3, w3, #2
  4076fc:	add	w3, w3, #0x1
  407700:	and	w3, w3, #0xfff00fff
  407704:	eor	w3, w3, w2
  407708:	sdiv	w0, w3, w1
  40770c:	msub	w0, w0, w1, w3
  407710:	add	w0, w0, #0x6
  407714:	add	w3, w0, w0, lsl #2
  407718:	lsl	w3, w3, #2
  40771c:	add	w3, w3, #0x1
  407720:	and	w3, w3, #0xfff00fff
  407724:	eor	w3, w3, w2
  407728:	sdiv	w0, w3, w1
  40772c:	msub	w0, w0, w1, w3
  407730:	add	w0, w0, #0x6
  407734:	add	w3, w0, w0, lsl #2
  407738:	lsl	w3, w3, #2
  40773c:	add	w3, w3, #0x1
  407740:	and	w3, w3, #0xfff00fff
  407744:	eor	w3, w3, w2
  407748:	sdiv	w0, w3, w1
  40774c:	msub	w0, w0, w1, w3
  407750:	add	w0, w0, #0x6
  407754:	add	w3, w0, w0, lsl #2
  407758:	lsl	w3, w3, #2
  40775c:	add	w3, w3, #0x1
  407760:	and	w3, w3, #0xfff00fff
  407764:	eor	w3, w3, w2
  407768:	sdiv	w0, w3, w1
  40776c:	msub	w0, w0, w1, w3
  407770:	add	w0, w0, #0x6
  407774:	add	w3, w0, w0, lsl #2
  407778:	lsl	w3, w3, #2
  40777c:	add	w3, w3, #0x1
  407780:	and	w3, w3, #0xfff00fff
  407784:	eor	w3, w3, w2
  407788:	sdiv	w0, w3, w1
  40778c:	msub	w0, w0, w1, w3
  407790:	add	w0, w0, #0x6
  407794:	add	w3, w0, w0, lsl #2
  407798:	lsl	w3, w3, #2
  40779c:	add	w3, w3, #0x1
  4077a0:	and	w3, w3, #0xfff00fff
  4077a4:	eor	w3, w3, w2
  4077a8:	sdiv	w0, w3, w1
  4077ac:	msub	w0, w0, w1, w3
  4077b0:	add	w0, w0, #0x6
  4077b4:	add	w3, w0, w0, lsl #2
  4077b8:	lsl	w3, w3, #2
  4077bc:	add	w3, w3, #0x1
  4077c0:	and	w3, w3, #0xfff00fff
  4077c4:	eor	w3, w3, w2
  4077c8:	sdiv	w0, w3, w1
  4077cc:	msub	w0, w0, w1, w3
  4077d0:	add	w0, w0, #0x6
  4077d4:	add	w3, w0, w0, lsl #2
  4077d8:	lsl	w3, w3, #2
  4077dc:	add	w3, w3, #0x1
  4077e0:	and	w3, w3, #0xfff00fff
  4077e4:	eor	w3, w3, w2
  4077e8:	sdiv	w0, w3, w1
  4077ec:	msub	w0, w0, w1, w3
  4077f0:	add	w0, w0, #0x6
  4077f4:	add	w3, w0, w0, lsl #2
  4077f8:	lsl	w3, w3, #2
  4077fc:	add	w3, w3, #0x1
  407800:	and	w3, w3, #0xfff00fff
  407804:	eor	w3, w3, w2
  407808:	sdiv	w0, w3, w1
  40780c:	msub	w0, w0, w1, w3
  407810:	add	w0, w0, #0x6
  407814:	add	w3, w0, w0, lsl #2
  407818:	lsl	w3, w3, #2
  40781c:	add	w3, w3, #0x1
  407820:	and	w3, w3, #0xfff00fff
  407824:	eor	w3, w3, w2
  407828:	sdiv	w0, w3, w1
  40782c:	msub	w0, w0, w1, w3
  407830:	add	w0, w0, #0x6
  407834:	add	w3, w0, w0, lsl #2
  407838:	lsl	w3, w3, #2
  40783c:	add	w3, w3, #0x1
  407840:	and	w3, w3, #0xfff00fff
  407844:	eor	w3, w3, w2
  407848:	sdiv	w0, w3, w1
  40784c:	msub	w0, w0, w1, w3
  407850:	add	w0, w0, #0x6
  407854:	add	w3, w0, w0, lsl #2
  407858:	lsl	w3, w3, #2
  40785c:	add	w3, w3, #0x1
  407860:	and	w3, w3, #0xfff00fff
  407864:	eor	w3, w3, w2
  407868:	sdiv	w0, w3, w1
  40786c:	msub	w0, w0, w1, w3
  407870:	add	w0, w0, #0x6
  407874:	add	w3, w0, w0, lsl #2
  407878:	lsl	w3, w3, #2
  40787c:	add	w3, w3, #0x1
  407880:	and	w3, w3, #0xfff00fff
  407884:	eor	w3, w3, w2
  407888:	sdiv	w0, w3, w1
  40788c:	msub	w0, w0, w1, w3
  407890:	add	w0, w0, #0x6
  407894:	add	w3, w0, w0, lsl #2
  407898:	lsl	w3, w3, #2
  40789c:	add	w3, w3, #0x1
  4078a0:	and	w3, w3, #0xfff00fff
  4078a4:	eor	w3, w3, w2
  4078a8:	sdiv	w0, w3, w1
  4078ac:	msub	w0, w0, w1, w3
  4078b0:	add	w0, w0, #0x6
  4078b4:	add	w3, w0, w0, lsl #2
  4078b8:	lsl	w3, w3, #2
  4078bc:	add	w3, w3, #0x1
  4078c0:	and	w3, w3, #0xfff00fff
  4078c4:	eor	w3, w3, w2
  4078c8:	sdiv	w0, w3, w1
  4078cc:	msub	w0, w0, w1, w3
  4078d0:	add	w0, w0, #0x6
  4078d4:	add	w3, w0, w0, lsl #2
  4078d8:	lsl	w3, w3, #2
  4078dc:	add	w3, w3, #0x1
  4078e0:	and	w3, w3, #0xfff00fff
  4078e4:	eor	w3, w3, w2
  4078e8:	sdiv	w0, w3, w1
  4078ec:	msub	w0, w0, w1, w3
  4078f0:	add	w0, w0, #0x6
  4078f4:	add	w3, w0, w0, lsl #2
  4078f8:	lsl	w3, w3, #2
  4078fc:	add	w3, w3, #0x1
  407900:	and	w3, w3, #0xfff00fff
  407904:	eor	w3, w3, w2
  407908:	sdiv	w0, w3, w1
  40790c:	msub	w0, w0, w1, w3
  407910:	add	w0, w0, #0x6
  407914:	add	w3, w0, w0, lsl #2
  407918:	lsl	w3, w3, #2
  40791c:	add	w3, w3, #0x1
  407920:	and	w3, w3, #0xfff00fff
  407924:	eor	w3, w3, w2
  407928:	sdiv	w0, w3, w1
  40792c:	msub	w0, w0, w1, w3
  407930:	add	w0, w0, #0x6
  407934:	add	w3, w0, w0, lsl #2
  407938:	lsl	w3, w3, #2
  40793c:	add	w3, w3, #0x1
  407940:	and	w3, w3, #0xfff00fff
  407944:	eor	w3, w3, w2
  407948:	sdiv	w0, w3, w1
  40794c:	msub	w0, w0, w1, w3
  407950:	add	w0, w0, #0x6
  407954:	add	w3, w0, w0, lsl #2
  407958:	lsl	w3, w3, #2
  40795c:	add	w3, w3, #0x1
  407960:	and	w3, w3, #0xfff00fff
  407964:	eor	w3, w3, w2
  407968:	sdiv	w0, w3, w1
  40796c:	msub	w0, w0, w1, w3
  407970:	add	w0, w0, #0x6
  407974:	add	w3, w0, w0, lsl #2
  407978:	lsl	w3, w3, #2
  40797c:	add	w3, w3, #0x1
  407980:	and	w3, w3, #0xfff00fff
  407984:	eor	w3, w3, w2
  407988:	sdiv	w0, w3, w1
  40798c:	msub	w0, w0, w1, w3
  407990:	add	w0, w0, #0x6
  407994:	add	w3, w0, w0, lsl #2
  407998:	lsl	w3, w3, #2
  40799c:	add	w3, w3, #0x1
  4079a0:	and	w3, w3, #0xfff00fff
  4079a4:	eor	w3, w3, w2
  4079a8:	sdiv	w0, w3, w1
  4079ac:	msub	w0, w0, w1, w3
  4079b0:	add	w0, w0, #0x6
  4079b4:	add	w3, w0, w0, lsl #2
  4079b8:	lsl	w3, w3, #2
  4079bc:	add	w3, w3, #0x1
  4079c0:	and	w3, w3, #0xfff00fff
  4079c4:	eor	w3, w3, w2
  4079c8:	sdiv	w0, w3, w1
  4079cc:	msub	w0, w0, w1, w3
  4079d0:	add	w0, w0, #0x6
  4079d4:	add	w3, w0, w0, lsl #2
  4079d8:	lsl	w3, w3, #2
  4079dc:	add	w3, w3, #0x1
  4079e0:	and	w3, w3, #0xfff00fff
  4079e4:	eor	w3, w3, w2
  4079e8:	sdiv	w0, w3, w1
  4079ec:	msub	w0, w0, w1, w3
  4079f0:	add	w0, w0, #0x6
  4079f4:	add	w3, w0, w0, lsl #2
  4079f8:	lsl	w3, w3, #2
  4079fc:	add	w3, w3, #0x1
  407a00:	and	w3, w3, #0xfff00fff
  407a04:	eor	w3, w3, w2
  407a08:	sdiv	w0, w3, w1
  407a0c:	msub	w0, w0, w1, w3
  407a10:	add	w0, w0, #0x6
  407a14:	add	w3, w0, w0, lsl #2
  407a18:	lsl	w3, w3, #2
  407a1c:	add	w3, w3, #0x1
  407a20:	and	w3, w3, #0xfff00fff
  407a24:	eor	w3, w3, w2
  407a28:	sdiv	w0, w3, w1
  407a2c:	msub	w0, w0, w1, w3
  407a30:	add	w0, w0, #0x6
  407a34:	add	w3, w0, w0, lsl #2
  407a38:	lsl	w3, w3, #2
  407a3c:	add	w3, w3, #0x1
  407a40:	and	w3, w3, #0xfff00fff
  407a44:	eor	w3, w3, w2
  407a48:	sdiv	w0, w3, w1
  407a4c:	msub	w0, w0, w1, w3
  407a50:	add	w0, w0, #0x6
  407a54:	add	w3, w0, w0, lsl #2
  407a58:	lsl	w3, w3, #2
  407a5c:	add	w3, w3, #0x1
  407a60:	and	w3, w3, #0xfff00fff
  407a64:	eor	w3, w3, w2
  407a68:	sdiv	w0, w3, w1
  407a6c:	msub	w0, w0, w1, w3
  407a70:	add	w0, w0, #0x6
  407a74:	add	w3, w0, w0, lsl #2
  407a78:	lsl	w3, w3, #2
  407a7c:	add	w3, w3, #0x1
  407a80:	and	w3, w3, #0xfff00fff
  407a84:	eor	w3, w3, w2
  407a88:	sdiv	w0, w3, w1
  407a8c:	msub	w0, w0, w1, w3
  407a90:	add	w0, w0, #0x6
  407a94:	add	w3, w0, w0, lsl #2
  407a98:	lsl	w3, w3, #2
  407a9c:	add	w3, w3, #0x1
  407aa0:	and	w3, w3, #0xfff00fff
  407aa4:	eor	w3, w3, w2
  407aa8:	sdiv	w0, w3, w1
  407aac:	msub	w0, w0, w1, w3
  407ab0:	add	w0, w0, #0x6
  407ab4:	add	w3, w0, w0, lsl #2
  407ab8:	lsl	w3, w3, #2
  407abc:	add	w3, w3, #0x1
  407ac0:	and	w3, w3, #0xfff00fff
  407ac4:	eor	w3, w3, w2
  407ac8:	sdiv	w0, w3, w1
  407acc:	msub	w0, w0, w1, w3
  407ad0:	add	w0, w0, #0x6
  407ad4:	add	w3, w0, w0, lsl #2
  407ad8:	lsl	w3, w3, #2
  407adc:	add	w3, w3, #0x1
  407ae0:	and	w3, w3, #0xfff00fff
  407ae4:	eor	w3, w3, w2
  407ae8:	sdiv	w0, w3, w1
  407aec:	msub	w0, w0, w1, w3
  407af0:	add	w0, w0, #0x6
  407af4:	add	w3, w0, w0, lsl #2
  407af8:	lsl	w3, w3, #2
  407afc:	add	w3, w3, #0x1
  407b00:	and	w3, w3, #0xfff00fff
  407b04:	eor	w3, w3, w2
  407b08:	sdiv	w0, w3, w1
  407b0c:	msub	w0, w0, w1, w3
  407b10:	add	w0, w0, #0x6
  407b14:	add	w3, w0, w0, lsl #2
  407b18:	lsl	w3, w3, #2
  407b1c:	add	w3, w3, #0x1
  407b20:	and	w3, w3, #0xfff00fff
  407b24:	eor	w3, w3, w2
  407b28:	sdiv	w0, w3, w1
  407b2c:	msub	w0, w0, w1, w3
  407b30:	add	w0, w0, #0x6
  407b34:	add	w3, w0, w0, lsl #2
  407b38:	lsl	w3, w3, #2
  407b3c:	add	w3, w3, #0x1
  407b40:	and	w3, w3, #0xfff00fff
  407b44:	eor	w3, w3, w2
  407b48:	sdiv	w0, w3, w1
  407b4c:	msub	w0, w0, w1, w3
  407b50:	add	w0, w0, #0x6
  407b54:	add	w3, w0, w0, lsl #2
  407b58:	lsl	w3, w3, #2
  407b5c:	add	w3, w3, #0x1
  407b60:	and	w3, w3, #0xfff00fff
  407b64:	eor	w3, w3, w2
  407b68:	sdiv	w0, w3, w1
  407b6c:	msub	w0, w0, w1, w3
  407b70:	add	w0, w0, #0x6
  407b74:	add	w3, w0, w0, lsl #2
  407b78:	lsl	w3, w3, #2
  407b7c:	add	w3, w3, #0x1
  407b80:	and	w3, w3, #0xfff00fff
  407b84:	eor	w3, w3, w2
  407b88:	sdiv	w0, w3, w1
  407b8c:	msub	w0, w0, w1, w3
  407b90:	add	w0, w0, #0x6
  407b94:	add	w3, w0, w0, lsl #2
  407b98:	lsl	w3, w3, #2
  407b9c:	add	w3, w3, #0x1
  407ba0:	and	w3, w3, #0xfff00fff
  407ba4:	eor	w3, w3, w2
  407ba8:	sdiv	w0, w3, w1
  407bac:	msub	w0, w0, w1, w3
  407bb0:	add	w0, w0, #0x6
  407bb4:	add	w3, w0, w0, lsl #2
  407bb8:	lsl	w3, w3, #2
  407bbc:	add	w3, w3, #0x1
  407bc0:	and	w3, w3, #0xfff00fff
  407bc4:	eor	w3, w3, w2
  407bc8:	sdiv	w0, w3, w1
  407bcc:	msub	w0, w0, w1, w3
  407bd0:	add	w0, w0, #0x6
  407bd4:	add	w3, w0, w0, lsl #2
  407bd8:	lsl	w3, w3, #2
  407bdc:	add	w3, w3, #0x1
  407be0:	and	w3, w3, #0xfff00fff
  407be4:	eor	w3, w3, w2
  407be8:	sdiv	w0, w3, w1
  407bec:	msub	w0, w0, w1, w3
  407bf0:	add	w0, w0, #0x6
  407bf4:	add	w3, w0, w0, lsl #2
  407bf8:	lsl	w3, w3, #2
  407bfc:	add	w3, w3, #0x1
  407c00:	and	w3, w3, #0xfff00fff
  407c04:	eor	w3, w3, w2
  407c08:	sdiv	w0, w3, w1
  407c0c:	msub	w0, w0, w1, w3
  407c10:	add	w0, w0, #0x6
  407c14:	add	w3, w0, w0, lsl #2
  407c18:	lsl	w3, w3, #2
  407c1c:	add	w3, w3, #0x1
  407c20:	and	w3, w3, #0xfff00fff
  407c24:	eor	w3, w3, w2
  407c28:	sdiv	w0, w3, w1
  407c2c:	msub	w0, w0, w1, w3
  407c30:	add	w0, w0, #0x6
  407c34:	add	w3, w0, w0, lsl #2
  407c38:	lsl	w3, w3, #2
  407c3c:	add	w3, w3, #0x1
  407c40:	and	w3, w3, #0xfff00fff
  407c44:	eor	w3, w3, w2
  407c48:	sdiv	w0, w3, w1
  407c4c:	msub	w0, w0, w1, w3
  407c50:	add	w0, w0, #0x6
  407c54:	add	w3, w0, w0, lsl #2
  407c58:	lsl	w3, w3, #2
  407c5c:	add	w3, w3, #0x1
  407c60:	and	w3, w3, #0xfff00fff
  407c64:	eor	w3, w3, w2
  407c68:	sdiv	w0, w3, w1
  407c6c:	msub	w0, w0, w1, w3
  407c70:	add	w0, w0, #0x6
  407c74:	add	w3, w0, w0, lsl #2
  407c78:	lsl	w3, w3, #2
  407c7c:	add	w3, w3, #0x1
  407c80:	and	w3, w3, #0xfff00fff
  407c84:	eor	w3, w3, w2
  407c88:	sdiv	w0, w3, w1
  407c8c:	msub	w0, w0, w1, w3
  407c90:	add	w0, w0, #0x6
  407c94:	add	w3, w0, w0, lsl #2
  407c98:	lsl	w3, w3, #2
  407c9c:	add	w3, w3, #0x1
  407ca0:	and	w3, w3, #0xfff00fff
  407ca4:	eor	w3, w3, w2
  407ca8:	sdiv	w0, w3, w1
  407cac:	msub	w0, w0, w1, w3
  407cb0:	add	w0, w0, #0x6
  407cb4:	add	w3, w0, w0, lsl #2
  407cb8:	lsl	w3, w3, #2
  407cbc:	add	w3, w3, #0x1
  407cc0:	and	w3, w3, #0xfff00fff
  407cc4:	eor	w3, w3, w2
  407cc8:	sdiv	w0, w3, w1
  407ccc:	msub	w0, w0, w1, w3
  407cd0:	add	w0, w0, #0x6
  407cd4:	add	w3, w0, w0, lsl #2
  407cd8:	lsl	w3, w3, #2
  407cdc:	add	w3, w3, #0x1
  407ce0:	and	w3, w3, #0xfff00fff
  407ce4:	eor	w3, w3, w2
  407ce8:	sdiv	w0, w3, w1
  407cec:	msub	w0, w0, w1, w3
  407cf0:	add	w0, w0, #0x6
  407cf4:	add	w3, w0, w0, lsl #2
  407cf8:	lsl	w3, w3, #2
  407cfc:	add	w3, w3, #0x1
  407d00:	and	w3, w3, #0xfff00fff
  407d04:	eor	w3, w3, w2
  407d08:	sdiv	w0, w3, w1
  407d0c:	msub	w0, w0, w1, w3
  407d10:	add	w0, w0, #0x6
  407d14:	add	w3, w0, w0, lsl #2
  407d18:	lsl	w3, w3, #2
  407d1c:	add	w3, w3, #0x1
  407d20:	and	w3, w3, #0xfff00fff
  407d24:	eor	w3, w3, w2
  407d28:	sdiv	w0, w3, w1
  407d2c:	msub	w0, w0, w1, w3
  407d30:	add	w0, w0, #0x6
  407d34:	add	w3, w0, w0, lsl #2
  407d38:	lsl	w3, w3, #2
  407d3c:	add	w3, w3, #0x1
  407d40:	and	w3, w3, #0xfff00fff
  407d44:	eor	w3, w3, w2
  407d48:	sdiv	w0, w3, w1
  407d4c:	msub	w0, w0, w1, w3
  407d50:	add	w0, w0, #0x6
  407d54:	add	w3, w0, w0, lsl #2
  407d58:	lsl	w3, w3, #2
  407d5c:	add	w3, w3, #0x1
  407d60:	and	w3, w3, #0xfff00fff
  407d64:	eor	w3, w3, w2
  407d68:	sdiv	w0, w3, w1
  407d6c:	msub	w0, w0, w1, w3
  407d70:	add	w0, w0, #0x6
  407d74:	add	w3, w0, w0, lsl #2
  407d78:	lsl	w3, w3, #2
  407d7c:	add	w3, w3, #0x1
  407d80:	and	w3, w3, #0xfff00fff
  407d84:	eor	w3, w3, w2
  407d88:	sdiv	w0, w3, w1
  407d8c:	msub	w0, w0, w1, w3
  407d90:	add	w0, w0, #0x6
  407d94:	add	w3, w0, w0, lsl #2
  407d98:	lsl	w3, w3, #2
  407d9c:	add	w3, w3, #0x1
  407da0:	and	w3, w3, #0xfff00fff
  407da4:	eor	w3, w3, w2
  407da8:	sdiv	w0, w3, w1
  407dac:	msub	w0, w0, w1, w3
  407db0:	add	w0, w0, #0x6
  407db4:	add	w3, w0, w0, lsl #2
  407db8:	lsl	w3, w3, #2
  407dbc:	add	w3, w3, #0x1
  407dc0:	and	w3, w3, #0xfff00fff
  407dc4:	eor	w3, w3, w2
  407dc8:	sdiv	w0, w3, w1
  407dcc:	msub	w0, w0, w1, w3
  407dd0:	add	w0, w0, #0x6
  407dd4:	add	w3, w0, w0, lsl #2
  407dd8:	lsl	w3, w3, #2
  407ddc:	add	w3, w3, #0x1
  407de0:	and	w3, w3, #0xfff00fff
  407de4:	eor	w3, w3, w2
  407de8:	sdiv	w0, w3, w1
  407dec:	msub	w0, w0, w1, w3
  407df0:	add	w0, w0, #0x6
  407df4:	add	w3, w0, w0, lsl #2
  407df8:	lsl	w3, w3, #2
  407dfc:	add	w3, w3, #0x1
  407e00:	and	w3, w3, #0xfff00fff
  407e04:	eor	w3, w3, w2
  407e08:	sdiv	w0, w3, w1
  407e0c:	msub	w0, w0, w1, w3
  407e10:	add	w0, w0, #0x6
  407e14:	add	w3, w0, w0, lsl #2
  407e18:	lsl	w3, w3, #2
  407e1c:	add	w3, w3, #0x1
  407e20:	and	w3, w3, #0xfff00fff
  407e24:	eor	w3, w3, w2
  407e28:	sdiv	w0, w3, w1
  407e2c:	msub	w0, w0, w1, w3
  407e30:	add	w0, w0, #0x6
  407e34:	add	w3, w0, w0, lsl #2
  407e38:	lsl	w3, w3, #2
  407e3c:	add	w3, w3, #0x1
  407e40:	and	w3, w3, #0xfff00fff
  407e44:	eor	w3, w3, w2
  407e48:	sdiv	w0, w3, w1
  407e4c:	msub	w0, w0, w1, w3
  407e50:	add	w0, w0, #0x6
  407e54:	add	w3, w0, w0, lsl #2
  407e58:	lsl	w3, w3, #2
  407e5c:	add	w3, w3, #0x1
  407e60:	and	w3, w3, #0xfff00fff
  407e64:	eor	w3, w3, w2
  407e68:	sdiv	w0, w3, w1
  407e6c:	msub	w0, w0, w1, w3
  407e70:	add	w0, w0, #0x6
  407e74:	add	w3, w0, w0, lsl #2
  407e78:	lsl	w3, w3, #2
  407e7c:	add	w3, w3, #0x1
  407e80:	and	w3, w3, #0xfff00fff
  407e84:	eor	w3, w3, w2
  407e88:	sdiv	w0, w3, w1
  407e8c:	msub	w0, w0, w1, w3
  407e90:	add	w0, w0, #0x6
  407e94:	add	w3, w0, w0, lsl #2
  407e98:	lsl	w3, w3, #2
  407e9c:	add	w3, w3, #0x1
  407ea0:	and	w3, w3, #0xfff00fff
  407ea4:	eor	w3, w3, w2
  407ea8:	sdiv	w0, w3, w1
  407eac:	msub	w0, w0, w1, w3
  407eb0:	add	w0, w0, #0x6
  407eb4:	add	w3, w0, w0, lsl #2
  407eb8:	lsl	w3, w3, #2
  407ebc:	add	w3, w3, #0x1
  407ec0:	and	w3, w3, #0xfff00fff
  407ec4:	eor	w3, w3, w2
  407ec8:	sdiv	w0, w3, w1
  407ecc:	msub	w0, w0, w1, w3
  407ed0:	add	w0, w0, #0x6
  407ed4:	add	w3, w0, w0, lsl #2
  407ed8:	lsl	w3, w3, #2
  407edc:	add	w3, w3, #0x1
  407ee0:	and	w3, w3, #0xfff00fff
  407ee4:	eor	w3, w3, w2
  407ee8:	sdiv	w0, w3, w1
  407eec:	msub	w0, w0, w1, w3
  407ef0:	add	w0, w0, #0x6
  407ef4:	add	w3, w0, w0, lsl #2
  407ef8:	lsl	w3, w3, #2
  407efc:	add	w3, w3, #0x1
  407f00:	and	w3, w3, #0xfff00fff
  407f04:	eor	w3, w3, w2
  407f08:	sdiv	w0, w3, w1
  407f0c:	msub	w0, w0, w1, w3
  407f10:	add	w0, w0, #0x6
  407f14:	add	w3, w0, w0, lsl #2
  407f18:	lsl	w3, w3, #2
  407f1c:	add	w3, w3, #0x1
  407f20:	and	w3, w3, #0xfff00fff
  407f24:	eor	w3, w3, w2
  407f28:	sdiv	w0, w3, w1
  407f2c:	msub	w0, w0, w1, w3
  407f30:	add	w0, w0, #0x6
  407f34:	add	w3, w0, w0, lsl #2
  407f38:	lsl	w3, w3, #2
  407f3c:	add	w3, w3, #0x1
  407f40:	and	w3, w3, #0xfff00fff
  407f44:	eor	w3, w3, w2
  407f48:	sdiv	w0, w3, w1
  407f4c:	msub	w0, w0, w1, w3
  407f50:	add	w0, w0, #0x6
  407f54:	add	w3, w0, w0, lsl #2
  407f58:	lsl	w3, w3, #2
  407f5c:	add	w3, w3, #0x1
  407f60:	and	w3, w3, #0xfff00fff
  407f64:	eor	w3, w3, w2
  407f68:	sdiv	w0, w3, w1
  407f6c:	msub	w0, w0, w1, w3
  407f70:	add	w0, w0, #0x6
  407f74:	add	w3, w0, w0, lsl #2
  407f78:	lsl	w3, w3, #2
  407f7c:	add	w3, w3, #0x1
  407f80:	and	w3, w3, #0xfff00fff
  407f84:	eor	w3, w3, w2
  407f88:	sdiv	w0, w3, w1
  407f8c:	msub	w0, w0, w1, w3
  407f90:	add	w0, w0, #0x6
  407f94:	add	w3, w0, w0, lsl #2
  407f98:	lsl	w3, w3, #2
  407f9c:	add	w3, w3, #0x1
  407fa0:	and	w3, w3, #0xfff00fff
  407fa4:	eor	w3, w3, w2
  407fa8:	sdiv	w0, w3, w1
  407fac:	msub	w0, w0, w1, w3
  407fb0:	add	w0, w0, #0x6
  407fb4:	add	w3, w0, w0, lsl #2
  407fb8:	lsl	w3, w3, #2
  407fbc:	add	w3, w3, #0x1
  407fc0:	and	w3, w3, #0xfff00fff
  407fc4:	eor	w3, w3, w2
  407fc8:	sdiv	w0, w3, w1
  407fcc:	msub	w0, w0, w1, w3
  407fd0:	add	w0, w0, #0x6
  407fd4:	add	w3, w0, w0, lsl #2
  407fd8:	lsl	w3, w3, #2
  407fdc:	add	w3, w3, #0x1
  407fe0:	and	w3, w3, #0xfff00fff
  407fe4:	eor	w3, w3, w2
  407fe8:	sdiv	w0, w3, w1
  407fec:	msub	w0, w0, w1, w3
  407ff0:	add	w0, w0, #0x6
  407ff4:	add	w3, w0, w0, lsl #2
  407ff8:	lsl	w3, w3, #2
  407ffc:	add	w3, w3, #0x1
  408000:	and	w3, w3, #0xfff00fff
  408004:	eor	w3, w3, w2
  408008:	sdiv	w0, w3, w1
  40800c:	msub	w0, w0, w1, w3
  408010:	add	w0, w0, #0x6
  408014:	add	w3, w0, w0, lsl #2
  408018:	lsl	w3, w3, #2
  40801c:	add	w3, w3, #0x1
  408020:	and	w3, w3, #0xfff00fff
  408024:	eor	w3, w3, w2
  408028:	sdiv	w0, w3, w1
  40802c:	msub	w0, w0, w1, w3
  408030:	add	w0, w0, #0x6
  408034:	add	w3, w0, w0, lsl #2
  408038:	lsl	w3, w3, #2
  40803c:	add	w3, w3, #0x1
  408040:	and	w3, w3, #0xfff00fff
  408044:	eor	w3, w3, w2
  408048:	sdiv	w0, w3, w1
  40804c:	msub	w0, w0, w1, w3
  408050:	add	w0, w0, #0x6
  408054:	add	w3, w0, w0, lsl #2
  408058:	lsl	w3, w3, #2
  40805c:	add	w3, w3, #0x1
  408060:	and	w3, w3, #0xfff00fff
  408064:	eor	w3, w3, w2
  408068:	sdiv	w0, w3, w1
  40806c:	msub	w0, w0, w1, w3
  408070:	add	w0, w0, #0x6
  408074:	add	w3, w0, w0, lsl #2
  408078:	lsl	w3, w3, #2
  40807c:	add	w3, w3, #0x1
  408080:	and	w3, w3, #0xfff00fff
  408084:	eor	w3, w3, w2
  408088:	sdiv	w0, w3, w1
  40808c:	msub	w0, w0, w1, w3
  408090:	add	w0, w0, #0x6
  408094:	add	w3, w0, w0, lsl #2
  408098:	lsl	w3, w3, #2
  40809c:	add	w3, w3, #0x1
  4080a0:	and	w3, w3, #0xfff00fff
  4080a4:	eor	w3, w3, w2
  4080a8:	sdiv	w0, w3, w1
  4080ac:	msub	w0, w0, w1, w3
  4080b0:	add	w0, w0, #0x6
  4080b4:	add	w3, w0, w0, lsl #2
  4080b8:	lsl	w3, w3, #2
  4080bc:	add	w3, w3, #0x1
  4080c0:	and	w3, w3, #0xfff00fff
  4080c4:	eor	w3, w3, w2
  4080c8:	sdiv	w0, w3, w1
  4080cc:	msub	w0, w0, w1, w3
  4080d0:	add	w0, w0, #0x6
  4080d4:	add	w3, w0, w0, lsl #2
  4080d8:	lsl	w3, w3, #2
  4080dc:	add	w3, w3, #0x1
  4080e0:	and	w3, w3, #0xfff00fff
  4080e4:	eor	w3, w3, w2
  4080e8:	sdiv	w0, w3, w1
  4080ec:	msub	w0, w0, w1, w3
  4080f0:	add	w0, w0, #0x6
  4080f4:	add	w3, w0, w0, lsl #2
  4080f8:	lsl	w3, w3, #2
  4080fc:	add	w3, w3, #0x1
  408100:	and	w3, w3, #0xfff00fff
  408104:	eor	w3, w3, w2
  408108:	sdiv	w0, w3, w1
  40810c:	msub	w0, w0, w1, w3
  408110:	add	w0, w0, #0x6
  408114:	add	w3, w0, w0, lsl #2
  408118:	lsl	w3, w3, #2
  40811c:	add	w3, w3, #0x1
  408120:	and	w3, w3, #0xfff00fff
  408124:	eor	w3, w3, w2
  408128:	sdiv	w0, w3, w1
  40812c:	msub	w0, w0, w1, w3
  408130:	add	w0, w0, #0x6
  408134:	add	w3, w0, w0, lsl #2
  408138:	lsl	w3, w3, #2
  40813c:	add	w3, w3, #0x1
  408140:	and	w3, w3, #0xfff00fff
  408144:	eor	w3, w3, w2
  408148:	sdiv	w0, w3, w1
  40814c:	msub	w0, w0, w1, w3
  408150:	add	w0, w0, #0x6
  408154:	add	w3, w0, w0, lsl #2
  408158:	lsl	w3, w3, #2
  40815c:	add	w3, w3, #0x1
  408160:	and	w3, w3, #0xfff00fff
  408164:	eor	w3, w3, w2
  408168:	sdiv	w0, w3, w1
  40816c:	msub	w0, w0, w1, w3
  408170:	add	w0, w0, #0x6
  408174:	add	w3, w0, w0, lsl #2
  408178:	lsl	w3, w3, #2
  40817c:	add	w3, w3, #0x1
  408180:	and	w3, w3, #0xfff00fff
  408184:	eor	w3, w3, w2
  408188:	sdiv	w0, w3, w1
  40818c:	msub	w0, w0, w1, w3
  408190:	add	w0, w0, #0x6
  408194:	add	w3, w0, w0, lsl #2
  408198:	lsl	w3, w3, #2
  40819c:	add	w3, w3, #0x1
  4081a0:	and	w3, w3, #0xfff00fff
  4081a4:	eor	w3, w3, w2
  4081a8:	sdiv	w0, w3, w1
  4081ac:	msub	w0, w0, w1, w3
  4081b0:	add	w0, w0, #0x6
  4081b4:	add	w3, w0, w0, lsl #2
  4081b8:	lsl	w3, w3, #2
  4081bc:	add	w3, w3, #0x1
  4081c0:	and	w3, w3, #0xfff00fff
  4081c4:	eor	w3, w3, w2
  4081c8:	sdiv	w0, w3, w1
  4081cc:	msub	w0, w0, w1, w3
  4081d0:	add	w0, w0, #0x6
  4081d4:	add	w3, w0, w0, lsl #2
  4081d8:	lsl	w3, w3, #2
  4081dc:	add	w3, w3, #0x1
  4081e0:	and	w3, w3, #0xfff00fff
  4081e4:	eor	w3, w3, w2
  4081e8:	sdiv	w0, w3, w1
  4081ec:	msub	w0, w0, w1, w3
  4081f0:	add	w0, w0, #0x6
  4081f4:	add	w3, w0, w0, lsl #2
  4081f8:	lsl	w3, w3, #2
  4081fc:	add	w3, w3, #0x1
  408200:	and	w3, w3, #0xfff00fff
  408204:	eor	w3, w3, w2
  408208:	sdiv	w0, w3, w1
  40820c:	msub	w0, w0, w1, w3
  408210:	add	w0, w0, #0x6
  408214:	add	w3, w0, w0, lsl #2
  408218:	lsl	w3, w3, #2
  40821c:	add	w3, w3, #0x1
  408220:	and	w3, w3, #0xfff00fff
  408224:	eor	w3, w3, w2
  408228:	sdiv	w0, w3, w1
  40822c:	msub	w0, w0, w1, w3
  408230:	add	w0, w0, #0x6
  408234:	add	w3, w0, w0, lsl #2
  408238:	lsl	w3, w3, #2
  40823c:	add	w3, w3, #0x1
  408240:	and	w3, w3, #0xfff00fff
  408244:	eor	w3, w3, w2
  408248:	sdiv	w0, w3, w1
  40824c:	msub	w0, w0, w1, w3
  408250:	add	w0, w0, #0x6
  408254:	add	w3, w0, w0, lsl #2
  408258:	lsl	w3, w3, #2
  40825c:	add	w3, w3, #0x1
  408260:	and	w3, w3, #0xfff00fff
  408264:	eor	w3, w3, w2
  408268:	sdiv	w0, w3, w1
  40826c:	msub	w0, w0, w1, w3
  408270:	add	w0, w0, #0x6
  408274:	add	w3, w0, w0, lsl #2
  408278:	lsl	w3, w3, #2
  40827c:	add	w3, w3, #0x1
  408280:	and	w3, w3, #0xfff00fff
  408284:	eor	w3, w3, w2
  408288:	sdiv	w0, w3, w1
  40828c:	msub	w0, w0, w1, w3
  408290:	add	w0, w0, #0x6
  408294:	add	w3, w0, w0, lsl #2
  408298:	lsl	w3, w3, #2
  40829c:	add	w3, w3, #0x1
  4082a0:	and	w3, w3, #0xfff00fff
  4082a4:	eor	w3, w3, w2
  4082a8:	sdiv	w0, w3, w1
  4082ac:	msub	w0, w0, w1, w3
  4082b0:	add	w0, w0, #0x6
  4082b4:	add	w3, w0, w0, lsl #2
  4082b8:	lsl	w3, w3, #2
  4082bc:	add	w3, w3, #0x1
  4082c0:	and	w3, w3, #0xfff00fff
  4082c4:	eor	w3, w3, w2
  4082c8:	sdiv	w0, w3, w1
  4082cc:	msub	w0, w0, w1, w3
  4082d0:	add	w0, w0, #0x6
  4082d4:	add	w3, w0, w0, lsl #2
  4082d8:	lsl	w3, w3, #2
  4082dc:	add	w3, w3, #0x1
  4082e0:	and	w3, w3, #0xfff00fff
  4082e4:	eor	w3, w3, w2
  4082e8:	sdiv	w0, w3, w1
  4082ec:	msub	w0, w0, w1, w3
  4082f0:	add	w0, w0, #0x6
  4082f4:	add	w3, w0, w0, lsl #2
  4082f8:	lsl	w3, w3, #2
  4082fc:	add	w3, w3, #0x1
  408300:	and	w3, w3, #0xfff00fff
  408304:	eor	w3, w3, w2
  408308:	sdiv	w0, w3, w1
  40830c:	msub	w0, w0, w1, w3
  408310:	add	w0, w0, #0x6
  408314:	add	w3, w0, w0, lsl #2
  408318:	lsl	w3, w3, #2
  40831c:	add	w3, w3, #0x1
  408320:	and	w3, w3, #0xfff00fff
  408324:	eor	w3, w3, w2
  408328:	sdiv	w0, w3, w1
  40832c:	msub	w0, w0, w1, w3
  408330:	add	w0, w0, #0x6
  408334:	add	w3, w0, w0, lsl #2
  408338:	lsl	w3, w3, #2
  40833c:	add	w3, w3, #0x1
  408340:	and	w3, w3, #0xfff00fff
  408344:	eor	w3, w3, w2
  408348:	sdiv	w0, w3, w1
  40834c:	msub	w0, w0, w1, w3
  408350:	add	w0, w0, #0x6
  408354:	add	w3, w0, w0, lsl #2
  408358:	lsl	w3, w3, #2
  40835c:	add	w3, w3, #0x1
  408360:	and	w3, w3, #0xfff00fff
  408364:	eor	w3, w3, w2
  408368:	sdiv	w0, w3, w1
  40836c:	msub	w0, w0, w1, w3
  408370:	add	w0, w0, #0x6
  408374:	add	w3, w0, w0, lsl #2
  408378:	lsl	w3, w3, #2
  40837c:	add	w3, w3, #0x1
  408380:	and	w3, w3, #0xfff00fff
  408384:	eor	w3, w3, w2
  408388:	sdiv	w0, w3, w1
  40838c:	msub	w0, w0, w1, w3
  408390:	add	w0, w0, #0x6
  408394:	add	w3, w0, w0, lsl #2
  408398:	lsl	w3, w3, #2
  40839c:	add	w3, w3, #0x1
  4083a0:	and	w3, w3, #0xfff00fff
  4083a4:	eor	w3, w3, w2
  4083a8:	sdiv	w0, w3, w1
  4083ac:	msub	w0, w0, w1, w3
  4083b0:	add	w0, w0, #0x6
  4083b4:	add	w3, w0, w0, lsl #2
  4083b8:	lsl	w3, w3, #2
  4083bc:	add	w3, w3, #0x1
  4083c0:	and	w3, w3, #0xfff00fff
  4083c4:	eor	w3, w3, w2
  4083c8:	sdiv	w0, w3, w1
  4083cc:	msub	w0, w0, w1, w3
  4083d0:	add	w0, w0, #0x6
  4083d4:	add	w3, w0, w0, lsl #2
  4083d8:	lsl	w3, w3, #2
  4083dc:	add	w3, w3, #0x1
  4083e0:	and	w3, w3, #0xfff00fff
  4083e4:	eor	w3, w3, w2
  4083e8:	sdiv	w0, w3, w1
  4083ec:	msub	w0, w0, w1, w3
  4083f0:	add	w0, w0, #0x6
  4083f4:	add	w3, w0, w0, lsl #2
  4083f8:	lsl	w3, w3, #2
  4083fc:	add	w3, w3, #0x1
  408400:	and	w3, w3, #0xfff00fff
  408404:	eor	w3, w3, w2
  408408:	sdiv	w0, w3, w1
  40840c:	msub	w0, w0, w1, w3
  408410:	add	w0, w0, #0x6
  408414:	add	w3, w0, w0, lsl #2
  408418:	lsl	w3, w3, #2
  40841c:	add	w3, w3, #0x1
  408420:	and	w3, w3, #0xfff00fff
  408424:	eor	w3, w3, w2
  408428:	sdiv	w0, w3, w1
  40842c:	msub	w0, w0, w1, w3
  408430:	add	w0, w0, #0x6
  408434:	add	w3, w0, w0, lsl #2
  408438:	lsl	w3, w3, #2
  40843c:	add	w3, w3, #0x1
  408440:	and	w3, w3, #0xfff00fff
  408444:	eor	w3, w3, w2
  408448:	sdiv	w0, w3, w1
  40844c:	msub	w0, w0, w1, w3
  408450:	add	w0, w0, #0x6
  408454:	add	w3, w0, w0, lsl #2
  408458:	lsl	w3, w3, #2
  40845c:	add	w3, w3, #0x1
  408460:	and	w3, w3, #0xfff00fff
  408464:	eor	w3, w3, w2
  408468:	sdiv	w0, w3, w1
  40846c:	msub	w0, w0, w1, w3
  408470:	add	w0, w0, #0x6
  408474:	add	w3, w0, w0, lsl #2
  408478:	lsl	w3, w3, #2
  40847c:	add	w3, w3, #0x1
  408480:	and	w3, w3, #0xfff00fff
  408484:	eor	w3, w3, w2
  408488:	sdiv	w0, w3, w1
  40848c:	msub	w0, w0, w1, w3
  408490:	add	w0, w0, #0x6
  408494:	add	w3, w0, w0, lsl #2
  408498:	lsl	w3, w3, #2
  40849c:	add	w3, w3, #0x1
  4084a0:	and	w3, w3, #0xfff00fff
  4084a4:	eor	w3, w3, w2
  4084a8:	sdiv	w0, w3, w1
  4084ac:	msub	w0, w0, w1, w3
  4084b0:	add	w0, w0, #0x6
  4084b4:	add	w3, w0, w0, lsl #2
  4084b8:	lsl	w3, w3, #2
  4084bc:	add	w3, w3, #0x1
  4084c0:	and	w3, w3, #0xfff00fff
  4084c4:	eor	w3, w3, w2
  4084c8:	sdiv	w0, w3, w1
  4084cc:	msub	w0, w0, w1, w3
  4084d0:	add	w0, w0, #0x6
  4084d4:	add	w3, w0, w0, lsl #2
  4084d8:	lsl	w3, w3, #2
  4084dc:	add	w3, w3, #0x1
  4084e0:	and	w3, w3, #0xfff00fff
  4084e4:	eor	w3, w3, w2
  4084e8:	sdiv	w0, w3, w1
  4084ec:	msub	w0, w0, w1, w3
  4084f0:	add	w0, w0, #0x6
  4084f4:	add	w3, w0, w0, lsl #2
  4084f8:	lsl	w3, w3, #2
  4084fc:	add	w3, w3, #0x1
  408500:	and	w3, w3, #0xfff00fff
  408504:	eor	w3, w3, w2
  408508:	sdiv	w0, w3, w1
  40850c:	msub	w0, w0, w1, w3
  408510:	add	w0, w0, #0x6
  408514:	add	w3, w0, w0, lsl #2
  408518:	lsl	w3, w3, #2
  40851c:	add	w3, w3, #0x1
  408520:	and	w3, w3, #0xfff00fff
  408524:	eor	w3, w3, w2
  408528:	sdiv	w0, w3, w1
  40852c:	msub	w0, w0, w1, w3
  408530:	add	w0, w0, #0x6
  408534:	add	w3, w0, w0, lsl #2
  408538:	lsl	w3, w3, #2
  40853c:	add	w3, w3, #0x1
  408540:	and	w3, w3, #0xfff00fff
  408544:	eor	w3, w3, w2
  408548:	sdiv	w0, w3, w1
  40854c:	msub	w0, w0, w1, w3
  408550:	add	w0, w0, #0x6
  408554:	add	w3, w0, w0, lsl #2
  408558:	lsl	w3, w3, #2
  40855c:	add	w3, w3, #0x1
  408560:	and	w3, w3, #0xfff00fff
  408564:	eor	w3, w3, w2
  408568:	sdiv	w0, w3, w1
  40856c:	msub	w0, w0, w1, w3
  408570:	add	w0, w0, #0x6
  408574:	add	w3, w0, w0, lsl #2
  408578:	lsl	w3, w3, #2
  40857c:	add	w3, w3, #0x1
  408580:	and	w3, w3, #0xfff00fff
  408584:	eor	w3, w3, w2
  408588:	sdiv	w0, w3, w1
  40858c:	msub	w0, w0, w1, w3
  408590:	add	w0, w0, #0x6
  408594:	add	w3, w0, w0, lsl #2
  408598:	lsl	w3, w3, #2
  40859c:	add	w3, w3, #0x1
  4085a0:	and	w3, w3, #0xfff00fff
  4085a4:	eor	w3, w3, w2
  4085a8:	sdiv	w0, w3, w1
  4085ac:	msub	w0, w0, w1, w3
  4085b0:	add	w0, w0, #0x6
  4085b4:	add	w3, w0, w0, lsl #2
  4085b8:	lsl	w3, w3, #2
  4085bc:	add	w3, w3, #0x1
  4085c0:	and	w3, w3, #0xfff00fff
  4085c4:	eor	w3, w3, w2
  4085c8:	sdiv	w0, w3, w1
  4085cc:	msub	w0, w0, w1, w3
  4085d0:	add	w0, w0, #0x6
  4085d4:	add	w3, w0, w0, lsl #2
  4085d8:	lsl	w3, w3, #2
  4085dc:	add	w3, w3, #0x1
  4085e0:	and	w3, w3, #0xfff00fff
  4085e4:	eor	w3, w3, w2
  4085e8:	sdiv	w0, w3, w1
  4085ec:	msub	w0, w0, w1, w3
  4085f0:	add	w0, w0, #0x6
  4085f4:	add	w3, w0, w0, lsl #2
  4085f8:	lsl	w3, w3, #2
  4085fc:	add	w3, w3, #0x1
  408600:	and	w3, w3, #0xfff00fff
  408604:	eor	w3, w3, w2
  408608:	sdiv	w0, w3, w1
  40860c:	msub	w0, w0, w1, w3
  408610:	add	w0, w0, #0x6
  408614:	add	w3, w0, w0, lsl #2
  408618:	lsl	w3, w3, #2
  40861c:	add	w3, w3, #0x1
  408620:	and	w3, w3, #0xfff00fff
  408624:	eor	w3, w3, w2
  408628:	sdiv	w0, w3, w1
  40862c:	msub	w0, w0, w1, w3
  408630:	add	w0, w0, #0x6
  408634:	add	w3, w0, w0, lsl #2
  408638:	lsl	w3, w3, #2
  40863c:	add	w3, w3, #0x1
  408640:	and	w3, w3, #0xfff00fff
  408644:	eor	w3, w3, w2
  408648:	sdiv	w0, w3, w1
  40864c:	msub	w0, w0, w1, w3
  408650:	add	w0, w0, #0x6
  408654:	add	w3, w0, w0, lsl #2
  408658:	lsl	w3, w3, #2
  40865c:	add	w3, w3, #0x1
  408660:	and	w3, w3, #0xfff00fff
  408664:	eor	w3, w3, w2
  408668:	sdiv	w0, w3, w1
  40866c:	msub	w0, w0, w1, w3
  408670:	add	w0, w0, #0x6
  408674:	add	w3, w0, w0, lsl #2
  408678:	lsl	w3, w3, #2
  40867c:	add	w3, w3, #0x1
  408680:	and	w3, w3, #0xfff00fff
  408684:	eor	w3, w3, w2
  408688:	sdiv	w0, w3, w1
  40868c:	msub	w0, w0, w1, w3
  408690:	add	w0, w0, #0x6
  408694:	add	w3, w0, w0, lsl #2
  408698:	lsl	w3, w3, #2
  40869c:	add	w3, w3, #0x1
  4086a0:	and	w3, w3, #0xfff00fff
  4086a4:	eor	w3, w3, w2
  4086a8:	sdiv	w0, w3, w1
  4086ac:	msub	w0, w0, w1, w3
  4086b0:	add	w0, w0, #0x6
  4086b4:	add	w3, w0, w0, lsl #2
  4086b8:	lsl	w3, w3, #2
  4086bc:	add	w3, w3, #0x1
  4086c0:	and	w3, w3, #0xfff00fff
  4086c4:	eor	w3, w3, w2
  4086c8:	sdiv	w0, w3, w1
  4086cc:	msub	w0, w0, w1, w3
  4086d0:	add	w0, w0, #0x6
  4086d4:	add	w3, w0, w0, lsl #2
  4086d8:	lsl	w3, w3, #2
  4086dc:	add	w3, w3, #0x1
  4086e0:	and	w3, w3, #0xfff00fff
  4086e4:	eor	w3, w3, w2
  4086e8:	sdiv	w0, w3, w1
  4086ec:	msub	w0, w0, w1, w3
  4086f0:	add	w0, w0, #0x6
  4086f4:	add	w3, w0, w0, lsl #2
  4086f8:	lsl	w3, w3, #2
  4086fc:	add	w3, w3, #0x1
  408700:	and	w3, w3, #0xfff00fff
  408704:	eor	w3, w3, w2
  408708:	sdiv	w0, w3, w1
  40870c:	msub	w0, w0, w1, w3
  408710:	add	w0, w0, #0x6
  408714:	add	w3, w0, w0, lsl #2
  408718:	lsl	w3, w3, #2
  40871c:	add	w3, w3, #0x1
  408720:	and	w3, w3, #0xfff00fff
  408724:	eor	w3, w3, w2
  408728:	sdiv	w0, w3, w1
  40872c:	msub	w0, w0, w1, w3
  408730:	add	w0, w0, #0x6
  408734:	add	w3, w0, w0, lsl #2
  408738:	lsl	w3, w3, #2
  40873c:	add	w3, w3, #0x1
  408740:	and	w3, w3, #0xfff00fff
  408744:	eor	w3, w3, w2
  408748:	sdiv	w0, w3, w1
  40874c:	msub	w0, w0, w1, w3
  408750:	add	w0, w0, #0x6
  408754:	add	w3, w0, w0, lsl #2
  408758:	lsl	w3, w3, #2
  40875c:	add	w3, w3, #0x1
  408760:	and	w3, w3, #0xfff00fff
  408764:	eor	w3, w3, w2
  408768:	sdiv	w0, w3, w1
  40876c:	msub	w0, w0, w1, w3
  408770:	add	w0, w0, #0x6
  408774:	add	w3, w0, w0, lsl #2
  408778:	lsl	w3, w3, #2
  40877c:	add	w3, w3, #0x1
  408780:	and	w3, w3, #0xfff00fff
  408784:	eor	w3, w3, w2
  408788:	sdiv	w0, w3, w1
  40878c:	msub	w0, w0, w1, w3
  408790:	add	w0, w0, #0x6
  408794:	add	w3, w0, w0, lsl #2
  408798:	lsl	w3, w3, #2
  40879c:	add	w3, w3, #0x1
  4087a0:	and	w3, w3, #0xfff00fff
  4087a4:	eor	w3, w3, w2
  4087a8:	sdiv	w0, w3, w1
  4087ac:	msub	w0, w0, w1, w3
  4087b0:	add	w0, w0, #0x6
  4087b4:	add	w3, w0, w0, lsl #2
  4087b8:	lsl	w3, w3, #2
  4087bc:	add	w3, w3, #0x1
  4087c0:	and	w3, w3, #0xfff00fff
  4087c4:	eor	w3, w3, w2
  4087c8:	sdiv	w0, w3, w1
  4087cc:	msub	w0, w0, w1, w3
  4087d0:	add	w0, w0, #0x6
  4087d4:	add	w3, w0, w0, lsl #2
  4087d8:	lsl	w3, w3, #2
  4087dc:	add	w3, w3, #0x1
  4087e0:	and	w3, w3, #0xfff00fff
  4087e4:	eor	w3, w3, w2
  4087e8:	sdiv	w0, w3, w1
  4087ec:	msub	w0, w0, w1, w3
  4087f0:	add	w0, w0, #0x6
  4087f4:	add	w3, w0, w0, lsl #2
  4087f8:	lsl	w3, w3, #2
  4087fc:	add	w3, w3, #0x1
  408800:	and	w3, w3, #0xfff00fff
  408804:	eor	w3, w3, w2
  408808:	sdiv	w0, w3, w1
  40880c:	msub	w0, w0, w1, w3
  408810:	add	w0, w0, #0x6
  408814:	add	w3, w0, w0, lsl #2
  408818:	lsl	w3, w3, #2
  40881c:	add	w3, w3, #0x1
  408820:	and	w3, w3, #0xfff00fff
  408824:	eor	w3, w3, w2
  408828:	sdiv	w0, w3, w1
  40882c:	msub	w0, w0, w1, w3
  408830:	add	w0, w0, #0x6
  408834:	add	w3, w0, w0, lsl #2
  408838:	lsl	w3, w3, #2
  40883c:	add	w3, w3, #0x1
  408840:	and	w3, w3, #0xfff00fff
  408844:	eor	w3, w3, w2
  408848:	sdiv	w0, w3, w1
  40884c:	msub	w0, w0, w1, w3
  408850:	add	w0, w0, #0x6
  408854:	add	w3, w0, w0, lsl #2
  408858:	lsl	w3, w3, #2
  40885c:	add	w3, w3, #0x1
  408860:	and	w3, w3, #0xfff00fff
  408864:	eor	w3, w3, w2
  408868:	sdiv	w0, w3, w1
  40886c:	msub	w0, w0, w1, w3
  408870:	add	w0, w0, #0x6
  408874:	add	w3, w0, w0, lsl #2
  408878:	lsl	w3, w3, #2
  40887c:	add	w3, w3, #0x1
  408880:	and	w3, w3, #0xfff00fff
  408884:	eor	w3, w3, w2
  408888:	sdiv	w0, w3, w1
  40888c:	msub	w0, w0, w1, w3
  408890:	add	w0, w0, #0x6
  408894:	add	w3, w0, w0, lsl #2
  408898:	lsl	w3, w3, #2
  40889c:	add	w3, w3, #0x1
  4088a0:	and	w3, w3, #0xfff00fff
  4088a4:	eor	w3, w3, w2
  4088a8:	sdiv	w0, w3, w1
  4088ac:	msub	w0, w0, w1, w3
  4088b0:	add	w0, w0, #0x6
  4088b4:	add	w3, w0, w0, lsl #2
  4088b8:	lsl	w3, w3, #2
  4088bc:	add	w3, w3, #0x1
  4088c0:	and	w3, w3, #0xfff00fff
  4088c4:	eor	w3, w3, w2
  4088c8:	sdiv	w0, w3, w1
  4088cc:	msub	w0, w0, w1, w3
  4088d0:	add	w0, w0, #0x6
  4088d4:	add	w3, w0, w0, lsl #2
  4088d8:	lsl	w3, w3, #2
  4088dc:	add	w3, w3, #0x1
  4088e0:	and	w3, w3, #0xfff00fff
  4088e4:	eor	w3, w3, w2
  4088e8:	sdiv	w0, w3, w1
  4088ec:	msub	w0, w0, w1, w3
  4088f0:	add	w0, w0, #0x6
  4088f4:	add	w3, w0, w0, lsl #2
  4088f8:	lsl	w3, w3, #2
  4088fc:	add	w3, w3, #0x1
  408900:	and	w3, w3, #0xfff00fff
  408904:	eor	w3, w3, w2
  408908:	sdiv	w0, w3, w1
  40890c:	msub	w0, w0, w1, w3
  408910:	add	w0, w0, #0x6
  408914:	add	w3, w0, w0, lsl #2
  408918:	lsl	w3, w3, #2
  40891c:	add	w3, w3, #0x1
  408920:	and	w3, w3, #0xfff00fff
  408924:	eor	w3, w3, w2
  408928:	sdiv	w0, w3, w1
  40892c:	msub	w0, w0, w1, w3
  408930:	add	w0, w0, #0x6
  408934:	add	w3, w0, w0, lsl #2
  408938:	lsl	w3, w3, #2
  40893c:	add	w3, w3, #0x1
  408940:	and	w3, w3, #0xfff00fff
  408944:	eor	w3, w3, w2
  408948:	sdiv	w0, w3, w1
  40894c:	msub	w0, w0, w1, w3
  408950:	add	w0, w0, #0x6
  408954:	add	w3, w0, w0, lsl #2
  408958:	lsl	w3, w3, #2
  40895c:	add	w3, w3, #0x1
  408960:	and	w3, w3, #0xfff00fff
  408964:	eor	w3, w3, w2
  408968:	sdiv	w0, w3, w1
  40896c:	msub	w0, w0, w1, w3
  408970:	add	w0, w0, #0x6
  408974:	add	w3, w0, w0, lsl #2
  408978:	lsl	w3, w3, #2
  40897c:	add	w3, w3, #0x1
  408980:	and	w3, w3, #0xfff00fff
  408984:	eor	w3, w3, w2
  408988:	sdiv	w0, w3, w1
  40898c:	msub	w0, w0, w1, w3
  408990:	add	w0, w0, #0x6
  408994:	add	w3, w0, w0, lsl #2
  408998:	lsl	w3, w3, #2
  40899c:	add	w3, w3, #0x1
  4089a0:	and	w3, w3, #0xfff00fff
  4089a4:	eor	w3, w3, w2
  4089a8:	sdiv	w0, w3, w1
  4089ac:	msub	w0, w0, w1, w3
  4089b0:	add	w0, w0, #0x6
  4089b4:	add	w3, w0, w0, lsl #2
  4089b8:	lsl	w3, w3, #2
  4089bc:	add	w3, w3, #0x1
  4089c0:	and	w3, w3, #0xfff00fff
  4089c4:	eor	w3, w3, w2
  4089c8:	sdiv	w0, w3, w1
  4089cc:	msub	w0, w0, w1, w3
  4089d0:	add	w0, w0, #0x6
  4089d4:	add	w3, w0, w0, lsl #2
  4089d8:	lsl	w3, w3, #2
  4089dc:	add	w3, w3, #0x1
  4089e0:	and	w3, w3, #0xfff00fff
  4089e4:	eor	w3, w3, w2
  4089e8:	sdiv	w0, w3, w1
  4089ec:	msub	w0, w0, w1, w3
  4089f0:	add	w0, w0, #0x6
  4089f4:	add	w3, w0, w0, lsl #2
  4089f8:	lsl	w3, w3, #2
  4089fc:	add	w3, w3, #0x1
  408a00:	and	w3, w3, #0xfff00fff
  408a04:	eor	w3, w3, w2
  408a08:	sdiv	w0, w3, w1
  408a0c:	msub	w0, w0, w1, w3
  408a10:	add	w0, w0, #0x6
  408a14:	add	w3, w0, w0, lsl #2
  408a18:	lsl	w3, w3, #2
  408a1c:	add	w3, w3, #0x1
  408a20:	and	w3, w3, #0xfff00fff
  408a24:	eor	w3, w3, w2
  408a28:	sdiv	w0, w3, w1
  408a2c:	msub	w0, w0, w1, w3
  408a30:	add	w0, w0, #0x6
  408a34:	add	w3, w0, w0, lsl #2
  408a38:	lsl	w3, w3, #2
  408a3c:	add	w3, w3, #0x1
  408a40:	and	w3, w3, #0xfff00fff
  408a44:	eor	w3, w3, w2
  408a48:	sdiv	w0, w3, w1
  408a4c:	msub	w0, w0, w1, w3
  408a50:	add	w0, w0, #0x6
  408a54:	add	w3, w0, w0, lsl #2
  408a58:	lsl	w3, w3, #2
  408a5c:	add	w3, w3, #0x1
  408a60:	and	w3, w3, #0xfff00fff
  408a64:	eor	w3, w3, w2
  408a68:	sdiv	w0, w3, w1
  408a6c:	msub	w0, w0, w1, w3
  408a70:	add	w0, w0, #0x6
  408a74:	add	w3, w0, w0, lsl #2
  408a78:	lsl	w3, w3, #2
  408a7c:	add	w3, w3, #0x1
  408a80:	and	w3, w3, #0xfff00fff
  408a84:	eor	w3, w3, w2
  408a88:	sdiv	w0, w3, w1
  408a8c:	msub	w0, w0, w1, w3
  408a90:	add	w0, w0, #0x6
  408a94:	add	w3, w0, w0, lsl #2
  408a98:	lsl	w3, w3, #2
  408a9c:	add	w3, w3, #0x1
  408aa0:	and	w3, w3, #0xfff00fff
  408aa4:	eor	w3, w3, w2
  408aa8:	sdiv	w0, w3, w1
  408aac:	msub	w0, w0, w1, w3
  408ab0:	add	w0, w0, #0x6
  408ab4:	add	w3, w0, w0, lsl #2
  408ab8:	lsl	w3, w3, #2
  408abc:	add	w3, w3, #0x1
  408ac0:	and	w3, w3, #0xfff00fff
  408ac4:	eor	w3, w3, w2
  408ac8:	sdiv	w0, w3, w1
  408acc:	msub	w0, w0, w1, w3
  408ad0:	add	w0, w0, #0x6
  408ad4:	add	w3, w0, w0, lsl #2
  408ad8:	lsl	w3, w3, #2
  408adc:	add	w3, w3, #0x1
  408ae0:	and	w3, w3, #0xfff00fff
  408ae4:	eor	w3, w3, w2
  408ae8:	sdiv	w0, w3, w1
  408aec:	msub	w0, w0, w1, w3
  408af0:	add	w0, w0, #0x6
  408af4:	add	w3, w0, w0, lsl #2
  408af8:	lsl	w3, w3, #2
  408afc:	add	w3, w3, #0x1
  408b00:	and	w3, w3, #0xfff00fff
  408b04:	eor	w3, w3, w2
  408b08:	sdiv	w0, w3, w1
  408b0c:	msub	w0, w0, w1, w3
  408b10:	add	w0, w0, #0x6
  408b14:	add	w3, w0, w0, lsl #2
  408b18:	lsl	w3, w3, #2
  408b1c:	add	w3, w3, #0x1
  408b20:	and	w3, w3, #0xfff00fff
  408b24:	eor	w3, w3, w2
  408b28:	sdiv	w0, w3, w1
  408b2c:	msub	w0, w0, w1, w3
  408b30:	add	w0, w0, #0x6
  408b34:	add	w3, w0, w0, lsl #2
  408b38:	lsl	w3, w3, #2
  408b3c:	add	w3, w3, #0x1
  408b40:	and	w3, w3, #0xfff00fff
  408b44:	eor	w3, w3, w2
  408b48:	sdiv	w0, w3, w1
  408b4c:	msub	w0, w0, w1, w3
  408b50:	add	w0, w0, #0x6
  408b54:	add	w3, w0, w0, lsl #2
  408b58:	lsl	w3, w3, #2
  408b5c:	add	w3, w3, #0x1
  408b60:	and	w3, w3, #0xfff00fff
  408b64:	eor	w3, w3, w2
  408b68:	sdiv	w0, w3, w1
  408b6c:	msub	w0, w0, w1, w3
  408b70:	add	w0, w0, #0x6
  408b74:	add	w3, w0, w0, lsl #2
  408b78:	lsl	w3, w3, #2
  408b7c:	add	w3, w3, #0x1
  408b80:	and	w3, w3, #0xfff00fff
  408b84:	eor	w3, w3, w2
  408b88:	sdiv	w0, w3, w1
  408b8c:	msub	w0, w0, w1, w3
  408b90:	add	w0, w0, #0x6
  408b94:	add	w3, w0, w0, lsl #2
  408b98:	lsl	w3, w3, #2
  408b9c:	add	w3, w3, #0x1
  408ba0:	and	w3, w3, #0xfff00fff
  408ba4:	eor	w3, w3, w2
  408ba8:	sdiv	w0, w3, w1
  408bac:	msub	w0, w0, w1, w3
  408bb0:	add	w0, w0, #0x6
  408bb4:	add	w3, w0, w0, lsl #2
  408bb8:	lsl	w3, w3, #2
  408bbc:	add	w3, w3, #0x1
  408bc0:	and	w3, w3, #0xfff00fff
  408bc4:	eor	w3, w3, w2
  408bc8:	sdiv	w0, w3, w1
  408bcc:	msub	w0, w0, w1, w3
  408bd0:	add	w0, w0, #0x6
  408bd4:	add	w3, w0, w0, lsl #2
  408bd8:	lsl	w3, w3, #2
  408bdc:	add	w3, w3, #0x1
  408be0:	and	w3, w3, #0xfff00fff
  408be4:	eor	w3, w3, w2
  408be8:	sdiv	w0, w3, w1
  408bec:	msub	w0, w0, w1, w3
  408bf0:	add	w0, w0, #0x6
  408bf4:	add	w3, w0, w0, lsl #2
  408bf8:	lsl	w3, w3, #2
  408bfc:	add	w3, w3, #0x1
  408c00:	and	w3, w3, #0xfff00fff
  408c04:	eor	w3, w3, w2
  408c08:	sdiv	w0, w3, w1
  408c0c:	msub	w0, w0, w1, w3
  408c10:	add	w0, w0, #0x6
  408c14:	add	w3, w0, w0, lsl #2
  408c18:	lsl	w3, w3, #2
  408c1c:	add	w3, w3, #0x1
  408c20:	and	w3, w3, #0xfff00fff
  408c24:	eor	w3, w3, w2
  408c28:	sdiv	w0, w3, w1
  408c2c:	msub	w0, w0, w1, w3
  408c30:	add	w0, w0, #0x6
  408c34:	add	w3, w0, w0, lsl #2
  408c38:	lsl	w3, w3, #2
  408c3c:	add	w3, w3, #0x1
  408c40:	and	w3, w3, #0xfff00fff
  408c44:	eor	w3, w3, w2
  408c48:	sdiv	w0, w3, w1
  408c4c:	msub	w0, w0, w1, w3
  408c50:	add	w0, w0, #0x6
  408c54:	add	w3, w0, w0, lsl #2
  408c58:	lsl	w3, w3, #2
  408c5c:	add	w3, w3, #0x1
  408c60:	and	w3, w3, #0xfff00fff
  408c64:	eor	w3, w3, w2
  408c68:	sdiv	w0, w3, w1
  408c6c:	msub	w0, w0, w1, w3
  408c70:	add	w0, w0, #0x6
  408c74:	add	w3, w0, w0, lsl #2
  408c78:	lsl	w3, w3, #2
  408c7c:	add	w3, w3, #0x1
  408c80:	and	w3, w3, #0xfff00fff
  408c84:	eor	w3, w3, w2
  408c88:	sdiv	w0, w3, w1
  408c8c:	msub	w0, w0, w1, w3
  408c90:	add	w0, w0, #0x6
  408c94:	add	w3, w0, w0, lsl #2
  408c98:	lsl	w3, w3, #2
  408c9c:	add	w3, w3, #0x1
  408ca0:	and	w3, w3, #0xfff00fff
  408ca4:	eor	w3, w3, w2
  408ca8:	sdiv	w0, w3, w1
  408cac:	msub	w0, w0, w1, w3
  408cb0:	add	w0, w0, #0x6
  408cb4:	add	w3, w0, w0, lsl #2
  408cb8:	lsl	w3, w3, #2
  408cbc:	add	w3, w3, #0x1
  408cc0:	and	w3, w3, #0xfff00fff
  408cc4:	eor	w3, w3, w2
  408cc8:	sdiv	w0, w3, w1
  408ccc:	msub	w0, w0, w1, w3
  408cd0:	add	w0, w0, #0x6
  408cd4:	add	w3, w0, w0, lsl #2
  408cd8:	lsl	w3, w3, #2
  408cdc:	add	w3, w3, #0x1
  408ce0:	and	w3, w3, #0xfff00fff
  408ce4:	eor	w3, w3, w2
  408ce8:	sdiv	w0, w3, w1
  408cec:	msub	w0, w0, w1, w3
  408cf0:	add	w0, w0, #0x6
  408cf4:	add	w3, w0, w0, lsl #2
  408cf8:	lsl	w3, w3, #2
  408cfc:	add	w3, w3, #0x1
  408d00:	and	w3, w3, #0xfff00fff
  408d04:	eor	w3, w3, w2
  408d08:	sdiv	w0, w3, w1
  408d0c:	msub	w0, w0, w1, w3
  408d10:	add	w0, w0, #0x6
  408d14:	add	w3, w0, w0, lsl #2
  408d18:	lsl	w3, w3, #2
  408d1c:	add	w3, w3, #0x1
  408d20:	and	w3, w3, #0xfff00fff
  408d24:	eor	w3, w3, w2
  408d28:	sdiv	w0, w3, w1
  408d2c:	msub	w0, w0, w1, w3
  408d30:	add	w0, w0, #0x6
  408d34:	add	w3, w0, w0, lsl #2
  408d38:	lsl	w3, w3, #2
  408d3c:	add	w3, w3, #0x1
  408d40:	and	w3, w3, #0xfff00fff
  408d44:	eor	w3, w3, w2
  408d48:	sdiv	w0, w3, w1
  408d4c:	msub	w0, w0, w1, w3
  408d50:	add	w0, w0, #0x6
  408d54:	add	w3, w0, w0, lsl #2
  408d58:	lsl	w3, w3, #2
  408d5c:	add	w3, w3, #0x1
  408d60:	and	w3, w3, #0xfff00fff
  408d64:	eor	w3, w3, w2
  408d68:	sdiv	w0, w3, w1
  408d6c:	msub	w0, w0, w1, w3
  408d70:	add	w0, w0, #0x6
  408d74:	add	w3, w0, w0, lsl #2
  408d78:	lsl	w3, w3, #2
  408d7c:	add	w3, w3, #0x1
  408d80:	and	w3, w3, #0xfff00fff
  408d84:	eor	w3, w3, w2
  408d88:	sdiv	w0, w3, w1
  408d8c:	msub	w0, w0, w1, w3
  408d90:	add	w0, w0, #0x6
  408d94:	add	w3, w0, w0, lsl #2
  408d98:	lsl	w3, w3, #2
  408d9c:	add	w3, w3, #0x1
  408da0:	and	w3, w3, #0xfff00fff
  408da4:	eor	w3, w3, w2
  408da8:	sdiv	w0, w3, w1
  408dac:	msub	w0, w0, w1, w3
  408db0:	add	w0, w0, #0x6
  408db4:	add	w3, w0, w0, lsl #2
  408db8:	lsl	w3, w3, #2
  408dbc:	add	w3, w3, #0x1
  408dc0:	and	w3, w3, #0xfff00fff
  408dc4:	eor	w3, w3, w2
  408dc8:	sdiv	w0, w3, w1
  408dcc:	msub	w0, w0, w1, w3
  408dd0:	add	w0, w0, #0x6
  408dd4:	add	w3, w0, w0, lsl #2
  408dd8:	lsl	w3, w3, #2
  408ddc:	add	w3, w3, #0x1
  408de0:	and	w3, w3, #0xfff00fff
  408de4:	eor	w3, w3, w2
  408de8:	sdiv	w0, w3, w1
  408dec:	msub	w0, w0, w1, w3
  408df0:	add	w0, w0, #0x6
  408df4:	add	w3, w0, w0, lsl #2
  408df8:	lsl	w3, w3, #2
  408dfc:	add	w3, w3, #0x1
  408e00:	and	w3, w3, #0xfff00fff
  408e04:	eor	w3, w3, w2
  408e08:	sdiv	w0, w3, w1
  408e0c:	msub	w0, w0, w1, w3
  408e10:	add	w0, w0, #0x6
  408e14:	add	w3, w0, w0, lsl #2
  408e18:	lsl	w3, w3, #2
  408e1c:	add	w3, w3, #0x1
  408e20:	and	w3, w3, #0xfff00fff
  408e24:	eor	w3, w3, w2
  408e28:	sdiv	w0, w3, w1
  408e2c:	msub	w0, w0, w1, w3
  408e30:	add	w0, w0, #0x6
  408e34:	add	w3, w0, w0, lsl #2
  408e38:	lsl	w3, w3, #2
  408e3c:	add	w3, w3, #0x1
  408e40:	and	w3, w3, #0xfff00fff
  408e44:	eor	w3, w3, w2
  408e48:	sdiv	w0, w3, w1
  408e4c:	msub	w0, w0, w1, w3
  408e50:	add	w0, w0, #0x6
  408e54:	add	w3, w0, w0, lsl #2
  408e58:	lsl	w3, w3, #2
  408e5c:	add	w3, w3, #0x1
  408e60:	and	w3, w3, #0xfff00fff
  408e64:	eor	w3, w3, w2
  408e68:	sdiv	w0, w3, w1
  408e6c:	msub	w0, w0, w1, w3
  408e70:	add	w0, w0, #0x6
  408e74:	add	w3, w0, w0, lsl #2
  408e78:	lsl	w3, w3, #2
  408e7c:	add	w3, w3, #0x1
  408e80:	and	w3, w3, #0xfff00fff
  408e84:	eor	w3, w3, w2
  408e88:	sdiv	w0, w3, w1
  408e8c:	msub	w0, w0, w1, w3
  408e90:	add	w0, w0, #0x6
  408e94:	add	w3, w0, w0, lsl #2
  408e98:	lsl	w3, w3, #2
  408e9c:	add	w3, w3, #0x1
  408ea0:	and	w3, w3, #0xfff00fff
  408ea4:	eor	w3, w3, w2
  408ea8:	sdiv	w0, w3, w1
  408eac:	msub	w0, w0, w1, w3
  408eb0:	add	w0, w0, #0x6
  408eb4:	add	w3, w0, w0, lsl #2
  408eb8:	lsl	w3, w3, #2
  408ebc:	add	w3, w3, #0x1
  408ec0:	and	w3, w3, #0xfff00fff
  408ec4:	eor	w3, w3, w2
  408ec8:	sdiv	w0, w3, w1
  408ecc:	msub	w0, w0, w1, w3
  408ed0:	add	w0, w0, #0x6
  408ed4:	add	w3, w0, w0, lsl #2
  408ed8:	lsl	w3, w3, #2
  408edc:	add	w3, w3, #0x1
  408ee0:	and	w3, w3, #0xfff00fff
  408ee4:	eor	w3, w3, w2
  408ee8:	sdiv	w0, w3, w1
  408eec:	msub	w0, w0, w1, w3
  408ef0:	add	w0, w0, #0x6
  408ef4:	add	w3, w0, w0, lsl #2
  408ef8:	lsl	w3, w3, #2
  408efc:	add	w3, w3, #0x1
  408f00:	and	w3, w3, #0xfff00fff
  408f04:	eor	w3, w3, w2
  408f08:	sdiv	w0, w3, w1
  408f0c:	msub	w0, w0, w1, w3
  408f10:	add	w0, w0, #0x6
  408f14:	add	w3, w0, w0, lsl #2
  408f18:	lsl	w3, w3, #2
  408f1c:	add	w3, w3, #0x1
  408f20:	and	w3, w3, #0xfff00fff
  408f24:	eor	w3, w3, w2
  408f28:	sdiv	w0, w3, w1
  408f2c:	msub	w0, w0, w1, w3
  408f30:	add	w0, w0, #0x6
  408f34:	add	w3, w0, w0, lsl #2
  408f38:	lsl	w3, w3, #2
  408f3c:	add	w3, w3, #0x1
  408f40:	and	w3, w3, #0xfff00fff
  408f44:	eor	w3, w3, w2
  408f48:	sdiv	w0, w3, w1
  408f4c:	msub	w0, w0, w1, w3
  408f50:	add	w0, w0, #0x6
  408f54:	add	w3, w0, w0, lsl #2
  408f58:	lsl	w3, w3, #2
  408f5c:	add	w3, w3, #0x1
  408f60:	and	w3, w3, #0xfff00fff
  408f64:	eor	w3, w3, w2
  408f68:	sdiv	w0, w3, w1
  408f6c:	msub	w0, w0, w1, w3
  408f70:	add	w0, w0, #0x6
  408f74:	add	w3, w0, w0, lsl #2
  408f78:	lsl	w3, w3, #2
  408f7c:	add	w3, w3, #0x1
  408f80:	and	w3, w3, #0xfff00fff
  408f84:	eor	w3, w3, w2
  408f88:	sdiv	w0, w3, w1
  408f8c:	msub	w0, w0, w1, w3
  408f90:	add	w0, w0, #0x6
  408f94:	add	w3, w0, w0, lsl #2
  408f98:	lsl	w3, w3, #2
  408f9c:	add	w3, w3, #0x1
  408fa0:	and	w3, w3, #0xfff00fff
  408fa4:	eor	w3, w3, w2
  408fa8:	sdiv	w0, w3, w1
  408fac:	msub	w0, w0, w1, w3
  408fb0:	add	w0, w0, #0x6
  408fb4:	add	w3, w0, w0, lsl #2
  408fb8:	lsl	w3, w3, #2
  408fbc:	add	w3, w3, #0x1
  408fc0:	and	w3, w3, #0xfff00fff
  408fc4:	eor	w3, w3, w2
  408fc8:	sdiv	w0, w3, w1
  408fcc:	msub	w0, w0, w1, w3
  408fd0:	add	w0, w0, #0x6
  408fd4:	add	w3, w0, w0, lsl #2
  408fd8:	lsl	w3, w3, #2
  408fdc:	add	w3, w3, #0x1
  408fe0:	and	w3, w3, #0xfff00fff
  408fe4:	eor	w3, w3, w2
  408fe8:	sdiv	w0, w3, w1
  408fec:	msub	w0, w0, w1, w3
  408ff0:	add	w0, w0, #0x6
  408ff4:	add	w3, w0, w0, lsl #2
  408ff8:	lsl	w3, w3, #2
  408ffc:	add	w3, w3, #0x1
  409000:	and	w3, w3, #0xfff00fff
  409004:	eor	w3, w3, w2
  409008:	sdiv	w0, w3, w1
  40900c:	msub	w0, w0, w1, w3
  409010:	add	w0, w0, #0x6
  409014:	add	w3, w0, w0, lsl #2
  409018:	lsl	w3, w3, #2
  40901c:	add	w3, w3, #0x1
  409020:	and	w3, w3, #0xfff00fff
  409024:	eor	w3, w3, w2
  409028:	sdiv	w0, w3, w1
  40902c:	msub	w0, w0, w1, w3
  409030:	add	w0, w0, #0x6
  409034:	add	w3, w0, w0, lsl #2
  409038:	lsl	w3, w3, #2
  40903c:	add	w3, w3, #0x1
  409040:	and	w3, w3, #0xfff00fff
  409044:	eor	w3, w3, w2
  409048:	sdiv	w0, w3, w1
  40904c:	msub	w0, w0, w1, w3
  409050:	add	w0, w0, #0x6
  409054:	add	w3, w0, w0, lsl #2
  409058:	lsl	w3, w3, #2
  40905c:	add	w3, w3, #0x1
  409060:	and	w3, w3, #0xfff00fff
  409064:	eor	w3, w3, w2
  409068:	sdiv	w0, w3, w1
  40906c:	msub	w0, w0, w1, w3
  409070:	add	w0, w0, #0x6
  409074:	add	w3, w0, w0, lsl #2
  409078:	lsl	w3, w3, #2
  40907c:	add	w3, w3, #0x1
  409080:	and	w3, w3, #0xfff00fff
  409084:	eor	w3, w3, w2
  409088:	sdiv	w0, w3, w1
  40908c:	msub	w0, w0, w1, w3
  409090:	add	w0, w0, #0x6
  409094:	add	w3, w0, w0, lsl #2
  409098:	lsl	w3, w3, #2
  40909c:	add	w3, w3, #0x1
  4090a0:	and	w3, w3, #0xfff00fff
  4090a4:	eor	w3, w3, w2
  4090a8:	sdiv	w0, w3, w1
  4090ac:	msub	w0, w0, w1, w3
  4090b0:	add	w0, w0, #0x6
  4090b4:	add	w3, w0, w0, lsl #2
  4090b8:	lsl	w3, w3, #2
  4090bc:	add	w3, w3, #0x1
  4090c0:	and	w3, w3, #0xfff00fff
  4090c4:	eor	w3, w3, w2
  4090c8:	sdiv	w0, w3, w1
  4090cc:	msub	w0, w0, w1, w3
  4090d0:	add	w0, w0, #0x6
  4090d4:	add	w3, w0, w0, lsl #2
  4090d8:	lsl	w3, w3, #2
  4090dc:	add	w3, w3, #0x1
  4090e0:	and	w3, w3, #0xfff00fff
  4090e4:	eor	w3, w3, w2
  4090e8:	sdiv	w0, w3, w1
  4090ec:	msub	w0, w0, w1, w3
  4090f0:	add	w0, w0, #0x6
  4090f4:	add	w3, w0, w0, lsl #2
  4090f8:	lsl	w3, w3, #2
  4090fc:	add	w3, w3, #0x1
  409100:	and	w3, w3, #0xfff00fff
  409104:	eor	w3, w3, w2
  409108:	sdiv	w0, w3, w1
  40910c:	msub	w0, w0, w1, w3
  409110:	add	w0, w0, #0x6
  409114:	add	w3, w0, w0, lsl #2
  409118:	lsl	w3, w3, #2
  40911c:	add	w3, w3, #0x1
  409120:	and	w3, w3, #0xfff00fff
  409124:	eor	w3, w3, w2
  409128:	sdiv	w0, w3, w1
  40912c:	msub	w0, w0, w1, w3
  409130:	add	w0, w0, #0x6
  409134:	add	w3, w0, w0, lsl #2
  409138:	lsl	w3, w3, #2
  40913c:	add	w3, w3, #0x1
  409140:	and	w3, w3, #0xfff00fff
  409144:	eor	w3, w3, w2
  409148:	sdiv	w0, w3, w1
  40914c:	msub	w0, w0, w1, w3
  409150:	add	w0, w0, #0x6
  409154:	add	w3, w0, w0, lsl #2
  409158:	lsl	w3, w3, #2
  40915c:	add	w3, w3, #0x1
  409160:	and	w3, w3, #0xfff00fff
  409164:	eor	w3, w3, w2
  409168:	sdiv	w0, w3, w1
  40916c:	msub	w0, w0, w1, w3
  409170:	add	w0, w0, #0x6
  409174:	add	w3, w0, w0, lsl #2
  409178:	lsl	w3, w3, #2
  40917c:	add	w3, w3, #0x1
  409180:	and	w3, w3, #0xfff00fff
  409184:	eor	w3, w3, w2
  409188:	sdiv	w0, w3, w1
  40918c:	msub	w0, w0, w1, w3
  409190:	add	w0, w0, #0x6
  409194:	add	w3, w0, w0, lsl #2
  409198:	lsl	w3, w3, #2
  40919c:	add	w3, w3, #0x1
  4091a0:	and	w3, w3, #0xfff00fff
  4091a4:	eor	w3, w3, w2
  4091a8:	sdiv	w0, w3, w1
  4091ac:	msub	w0, w0, w1, w3
  4091b0:	add	w0, w0, #0x6
  4091b4:	add	w3, w0, w0, lsl #2
  4091b8:	lsl	w3, w3, #2
  4091bc:	add	w3, w3, #0x1
  4091c0:	and	w3, w3, #0xfff00fff
  4091c4:	eor	w3, w3, w2
  4091c8:	sdiv	w0, w3, w1
  4091cc:	msub	w0, w0, w1, w3
  4091d0:	add	w0, w0, #0x6
  4091d4:	add	w3, w0, w0, lsl #2
  4091d8:	lsl	w3, w3, #2
  4091dc:	add	w3, w3, #0x1
  4091e0:	and	w3, w3, #0xfff00fff
  4091e4:	eor	w3, w3, w2
  4091e8:	sdiv	w0, w3, w1
  4091ec:	msub	w0, w0, w1, w3
  4091f0:	add	w0, w0, #0x6
  4091f4:	add	w3, w0, w0, lsl #2
  4091f8:	lsl	w3, w3, #2
  4091fc:	add	w3, w3, #0x1
  409200:	and	w3, w3, #0xfff00fff
  409204:	eor	w3, w3, w2
  409208:	sdiv	w0, w3, w1
  40920c:	msub	w0, w0, w1, w3
  409210:	add	w0, w0, #0x6
  409214:	add	w3, w0, w0, lsl #2
  409218:	lsl	w3, w3, #2
  40921c:	add	w3, w3, #0x1
  409220:	and	w3, w3, #0xfff00fff
  409224:	eor	w3, w3, w2
  409228:	sdiv	w0, w3, w1
  40922c:	msub	w0, w0, w1, w3
  409230:	add	w0, w0, #0x6
  409234:	add	w3, w0, w0, lsl #2
  409238:	lsl	w3, w3, #2
  40923c:	add	w3, w3, #0x1
  409240:	and	w3, w3, #0xfff00fff
  409244:	eor	w3, w3, w2
  409248:	sdiv	w0, w3, w1
  40924c:	msub	w0, w0, w1, w3
  409250:	add	w0, w0, #0x6
  409254:	add	w3, w0, w0, lsl #2
  409258:	lsl	w3, w3, #2
  40925c:	add	w3, w3, #0x1
  409260:	and	w3, w3, #0xfff00fff
  409264:	eor	w3, w3, w2
  409268:	sdiv	w0, w3, w1
  40926c:	msub	w0, w0, w1, w3
  409270:	add	w0, w0, #0x6
  409274:	add	w3, w0, w0, lsl #2
  409278:	lsl	w3, w3, #2
  40927c:	add	w3, w3, #0x1
  409280:	and	w3, w3, #0xfff00fff
  409284:	eor	w3, w3, w2
  409288:	sdiv	w0, w3, w1
  40928c:	msub	w0, w0, w1, w3
  409290:	add	w0, w0, #0x6
  409294:	add	w3, w0, w0, lsl #2
  409298:	lsl	w3, w3, #2
  40929c:	add	w3, w3, #0x1
  4092a0:	and	w3, w3, #0xfff00fff
  4092a4:	eor	w3, w3, w2
  4092a8:	sdiv	w0, w3, w1
  4092ac:	msub	w0, w0, w1, w3
  4092b0:	add	w0, w0, #0x6
  4092b4:	add	w3, w0, w0, lsl #2
  4092b8:	lsl	w3, w3, #2
  4092bc:	add	w3, w3, #0x1
  4092c0:	and	w3, w3, #0xfff00fff
  4092c4:	eor	w3, w3, w2
  4092c8:	sdiv	w0, w3, w1
  4092cc:	msub	w0, w0, w1, w3
  4092d0:	add	w0, w0, #0x6
  4092d4:	add	w3, w0, w0, lsl #2
  4092d8:	lsl	w3, w3, #2
  4092dc:	add	w3, w3, #0x1
  4092e0:	and	w3, w3, #0xfff00fff
  4092e4:	eor	w3, w3, w2
  4092e8:	sdiv	w0, w3, w1
  4092ec:	msub	w0, w0, w1, w3
  4092f0:	add	w0, w0, #0x6
  4092f4:	add	w3, w0, w0, lsl #2
  4092f8:	lsl	w3, w3, #2
  4092fc:	add	w3, w3, #0x1
  409300:	and	w3, w3, #0xfff00fff
  409304:	eor	w3, w3, w2
  409308:	sdiv	w0, w3, w1
  40930c:	msub	w0, w0, w1, w3
  409310:	add	w0, w0, #0x6
  409314:	add	w3, w0, w0, lsl #2
  409318:	lsl	w3, w3, #2
  40931c:	add	w3, w3, #0x1
  409320:	and	w3, w3, #0xfff00fff
  409324:	eor	w3, w3, w2
  409328:	sdiv	w0, w3, w1
  40932c:	msub	w0, w0, w1, w3
  409330:	add	w0, w0, #0x6
  409334:	add	w3, w0, w0, lsl #2
  409338:	lsl	w3, w3, #2
  40933c:	add	w3, w3, #0x1
  409340:	and	w3, w3, #0xfff00fff
  409344:	eor	w3, w3, w2
  409348:	sdiv	w0, w3, w1
  40934c:	msub	w0, w0, w1, w3
  409350:	add	w0, w0, #0x6
  409354:	add	w3, w0, w0, lsl #2
  409358:	lsl	w3, w3, #2
  40935c:	add	w3, w3, #0x1
  409360:	and	w3, w3, #0xfff00fff
  409364:	eor	w3, w3, w2
  409368:	sdiv	w0, w3, w1
  40936c:	msub	w0, w0, w1, w3
  409370:	add	w0, w0, #0x6
  409374:	add	w3, w0, w0, lsl #2
  409378:	lsl	w3, w3, #2
  40937c:	add	w3, w3, #0x1
  409380:	and	w3, w3, #0xfff00fff
  409384:	eor	w3, w3, w2
  409388:	sdiv	w0, w3, w1
  40938c:	msub	w0, w0, w1, w3
  409390:	add	w0, w0, #0x6
  409394:	add	w3, w0, w0, lsl #2
  409398:	lsl	w3, w3, #2
  40939c:	add	w3, w3, #0x1
  4093a0:	and	w3, w3, #0xfff00fff
  4093a4:	eor	w3, w3, w2
  4093a8:	sdiv	w0, w3, w1
  4093ac:	msub	w0, w0, w1, w3
  4093b0:	add	w0, w0, #0x6
  4093b4:	add	w3, w0, w0, lsl #2
  4093b8:	lsl	w3, w3, #2
  4093bc:	add	w3, w3, #0x1
  4093c0:	and	w3, w3, #0xfff00fff
  4093c4:	eor	w3, w3, w2
  4093c8:	sdiv	w0, w3, w1
  4093cc:	msub	w0, w0, w1, w3
  4093d0:	add	w0, w0, #0x6
  4093d4:	add	w3, w0, w0, lsl #2
  4093d8:	lsl	w3, w3, #2
  4093dc:	add	w3, w3, #0x1
  4093e0:	and	w3, w3, #0xfff00fff
  4093e4:	eor	w3, w3, w2
  4093e8:	sdiv	w0, w3, w1
  4093ec:	msub	w0, w0, w1, w3
  4093f0:	add	w0, w0, #0x6
  4093f4:	add	w3, w0, w0, lsl #2
  4093f8:	lsl	w3, w3, #2
  4093fc:	add	w3, w3, #0x1
  409400:	and	w3, w3, #0xfff00fff
  409404:	eor	w3, w3, w2
  409408:	sdiv	w0, w3, w1
  40940c:	msub	w0, w0, w1, w3
  409410:	add	w0, w0, #0x6
  409414:	add	w3, w0, w0, lsl #2
  409418:	lsl	w3, w3, #2
  40941c:	add	w3, w3, #0x1
  409420:	and	w3, w3, #0xfff00fff
  409424:	eor	w3, w3, w2
  409428:	sdiv	w0, w3, w1
  40942c:	msub	w0, w0, w1, w3
  409430:	add	w0, w0, #0x6
  409434:	add	w3, w0, w0, lsl #2
  409438:	lsl	w3, w3, #2
  40943c:	add	w3, w3, #0x1
  409440:	and	w3, w3, #0xfff00fff
  409444:	eor	w3, w3, w2
  409448:	sdiv	w0, w3, w1
  40944c:	msub	w0, w0, w1, w3
  409450:	add	w0, w0, #0x6
  409454:	add	w3, w0, w0, lsl #2
  409458:	lsl	w3, w3, #2
  40945c:	add	w3, w3, #0x1
  409460:	and	w3, w3, #0xfff00fff
  409464:	eor	w3, w3, w2
  409468:	sdiv	w0, w3, w1
  40946c:	msub	w0, w0, w1, w3
  409470:	add	w0, w0, #0x6
  409474:	add	w3, w0, w0, lsl #2
  409478:	lsl	w3, w3, #2
  40947c:	add	w3, w3, #0x1
  409480:	and	w3, w3, #0xfff00fff
  409484:	eor	w3, w3, w2
  409488:	sdiv	w0, w3, w1
  40948c:	msub	w0, w0, w1, w3
  409490:	add	w0, w0, #0x6
  409494:	add	w3, w0, w0, lsl #2
  409498:	lsl	w3, w3, #2
  40949c:	add	w3, w3, #0x1
  4094a0:	and	w3, w3, #0xfff00fff
  4094a4:	eor	w3, w3, w2
  4094a8:	sdiv	w0, w3, w1
  4094ac:	msub	w0, w0, w1, w3
  4094b0:	add	w0, w0, #0x6
  4094b4:	add	w3, w0, w0, lsl #2
  4094b8:	lsl	w3, w3, #2
  4094bc:	add	w3, w3, #0x1
  4094c0:	and	w3, w3, #0xfff00fff
  4094c4:	eor	w3, w3, w2
  4094c8:	sdiv	w0, w3, w1
  4094cc:	msub	w0, w0, w1, w3
  4094d0:	add	w0, w0, #0x6
  4094d4:	add	w3, w0, w0, lsl #2
  4094d8:	lsl	w3, w3, #2
  4094dc:	add	w3, w3, #0x1
  4094e0:	and	w3, w3, #0xfff00fff
  4094e4:	eor	w3, w3, w2
  4094e8:	sdiv	w0, w3, w1
  4094ec:	msub	w0, w0, w1, w3
  4094f0:	add	w0, w0, #0x6
  4094f4:	add	w3, w0, w0, lsl #2
  4094f8:	lsl	w3, w3, #2
  4094fc:	add	w3, w3, #0x1
  409500:	and	w3, w3, #0xfff00fff
  409504:	eor	w3, w3, w2
  409508:	sdiv	w0, w3, w1
  40950c:	msub	w0, w0, w1, w3
  409510:	add	w0, w0, #0x6
  409514:	add	w3, w0, w0, lsl #2
  409518:	lsl	w3, w3, #2
  40951c:	add	w3, w3, #0x1
  409520:	and	w3, w3, #0xfff00fff
  409524:	eor	w3, w3, w2
  409528:	sdiv	w0, w3, w1
  40952c:	msub	w0, w0, w1, w3
  409530:	add	w0, w0, #0x6
  409534:	add	w3, w0, w0, lsl #2
  409538:	lsl	w3, w3, #2
  40953c:	add	w3, w3, #0x1
  409540:	and	w3, w3, #0xfff00fff
  409544:	eor	w3, w3, w2
  409548:	sdiv	w0, w3, w1
  40954c:	msub	w0, w0, w1, w3
  409550:	add	w0, w0, #0x6
  409554:	add	w3, w0, w0, lsl #2
  409558:	lsl	w3, w3, #2
  40955c:	add	w3, w3, #0x1
  409560:	and	w3, w3, #0xfff00fff
  409564:	eor	w3, w3, w2
  409568:	sdiv	w0, w3, w1
  40956c:	msub	w0, w0, w1, w3
  409570:	add	w0, w0, #0x6
  409574:	add	w3, w0, w0, lsl #2
  409578:	lsl	w3, w3, #2
  40957c:	add	w3, w3, #0x1
  409580:	and	w3, w3, #0xfff00fff
  409584:	eor	w3, w3, w2
  409588:	sdiv	w0, w3, w1
  40958c:	msub	w0, w0, w1, w3
  409590:	add	w0, w0, #0x6
  409594:	add	w3, w0, w0, lsl #2
  409598:	lsl	w3, w3, #2
  40959c:	add	w3, w3, #0x1
  4095a0:	and	w3, w3, #0xfff00fff
  4095a4:	eor	w3, w3, w2
  4095a8:	sdiv	w0, w3, w1
  4095ac:	msub	w0, w0, w1, w3
  4095b0:	add	w0, w0, #0x6
  4095b4:	add	w3, w0, w0, lsl #2
  4095b8:	lsl	w3, w3, #2
  4095bc:	add	w3, w3, #0x1
  4095c0:	and	w3, w3, #0xfff00fff
  4095c4:	eor	w3, w3, w2
  4095c8:	sdiv	w0, w3, w1
  4095cc:	msub	w0, w0, w1, w3
  4095d0:	add	w0, w0, #0x6
  4095d4:	add	w3, w0, w0, lsl #2
  4095d8:	lsl	w3, w3, #2
  4095dc:	add	w3, w3, #0x1
  4095e0:	and	w3, w3, #0xfff00fff
  4095e4:	eor	w3, w3, w2
  4095e8:	sdiv	w0, w3, w1
  4095ec:	msub	w0, w0, w1, w3
  4095f0:	add	w0, w0, #0x6
  4095f4:	add	w3, w0, w0, lsl #2
  4095f8:	lsl	w3, w3, #2
  4095fc:	add	w3, w3, #0x1
  409600:	and	w3, w3, #0xfff00fff
  409604:	eor	w3, w3, w2
  409608:	sdiv	w0, w3, w1
  40960c:	msub	w0, w0, w1, w3
  409610:	add	w0, w0, #0x6
  409614:	add	w3, w0, w0, lsl #2
  409618:	lsl	w3, w3, #2
  40961c:	add	w3, w3, #0x1
  409620:	and	w3, w3, #0xfff00fff
  409624:	eor	w3, w3, w2
  409628:	sdiv	w0, w3, w1
  40962c:	msub	w0, w0, w1, w3
  409630:	add	w0, w0, #0x6
  409634:	add	w3, w0, w0, lsl #2
  409638:	lsl	w3, w3, #2
  40963c:	add	w3, w3, #0x1
  409640:	and	w3, w3, #0xfff00fff
  409644:	eor	w3, w3, w2
  409648:	sdiv	w0, w3, w1
  40964c:	msub	w0, w0, w1, w3
  409650:	add	w0, w0, #0x6
  409654:	add	w3, w0, w0, lsl #2
  409658:	lsl	w3, w3, #2
  40965c:	add	w3, w3, #0x1
  409660:	and	w3, w3, #0xfff00fff
  409664:	eor	w3, w3, w2
  409668:	sdiv	w0, w3, w1
  40966c:	msub	w0, w0, w1, w3
  409670:	add	w0, w0, #0x6
  409674:	add	w3, w0, w0, lsl #2
  409678:	lsl	w3, w3, #2
  40967c:	add	w3, w3, #0x1
  409680:	and	w3, w3, #0xfff00fff
  409684:	eor	w3, w3, w2
  409688:	sdiv	w0, w3, w1
  40968c:	msub	w0, w0, w1, w3
  409690:	add	w0, w0, #0x6
  409694:	add	w3, w0, w0, lsl #2
  409698:	lsl	w3, w3, #2
  40969c:	add	w3, w3, #0x1
  4096a0:	and	w3, w3, #0xfff00fff
  4096a4:	eor	w3, w3, w2
  4096a8:	sdiv	w0, w3, w1
  4096ac:	msub	w0, w0, w1, w3
  4096b0:	add	w0, w0, #0x6
  4096b4:	add	w3, w0, w0, lsl #2
  4096b8:	lsl	w3, w3, #2
  4096bc:	add	w3, w3, #0x1
  4096c0:	and	w3, w3, #0xfff00fff
  4096c4:	eor	w3, w3, w2
  4096c8:	sdiv	w0, w3, w1
  4096cc:	msub	w0, w0, w1, w3
  4096d0:	add	w0, w0, #0x6
  4096d4:	add	w3, w0, w0, lsl #2
  4096d8:	lsl	w3, w3, #2
  4096dc:	add	w3, w3, #0x1
  4096e0:	and	w3, w3, #0xfff00fff
  4096e4:	eor	w3, w3, w2
  4096e8:	sdiv	w0, w3, w1
  4096ec:	msub	w0, w0, w1, w3
  4096f0:	add	w0, w0, #0x6
  4096f4:	add	w3, w0, w0, lsl #2
  4096f8:	lsl	w3, w3, #2
  4096fc:	add	w3, w3, #0x1
  409700:	and	w3, w3, #0xfff00fff
  409704:	eor	w3, w3, w2
  409708:	sdiv	w0, w3, w1
  40970c:	msub	w0, w0, w1, w3
  409710:	add	w0, w0, #0x6
  409714:	add	w3, w0, w0, lsl #2
  409718:	lsl	w3, w3, #2
  40971c:	add	w3, w3, #0x1
  409720:	and	w3, w3, #0xfff00fff
  409724:	eor	w3, w3, w2
  409728:	sdiv	w0, w3, w1
  40972c:	msub	w0, w0, w1, w3
  409730:	add	w0, w0, #0x6
  409734:	add	w3, w0, w0, lsl #2
  409738:	lsl	w3, w3, #2
  40973c:	add	w3, w3, #0x1
  409740:	and	w3, w3, #0xfff00fff
  409744:	eor	w3, w3, w2
  409748:	sdiv	w0, w3, w1
  40974c:	msub	w0, w0, w1, w3
  409750:	add	w0, w0, #0x6
  409754:	add	w3, w0, w0, lsl #2
  409758:	lsl	w3, w3, #2
  40975c:	add	w3, w3, #0x1
  409760:	and	w3, w3, #0xfff00fff
  409764:	eor	w3, w3, w2
  409768:	sdiv	w0, w3, w1
  40976c:	msub	w0, w0, w1, w3
  409770:	add	w0, w0, #0x6
  409774:	add	w3, w0, w0, lsl #2
  409778:	lsl	w3, w3, #2
  40977c:	add	w3, w3, #0x1
  409780:	and	w3, w3, #0xfff00fff
  409784:	eor	w3, w3, w2
  409788:	sdiv	w0, w3, w1
  40978c:	msub	w0, w0, w1, w3
  409790:	add	w0, w0, #0x6
  409794:	add	w3, w0, w0, lsl #2
  409798:	lsl	w3, w3, #2
  40979c:	add	w3, w3, #0x1
  4097a0:	and	w3, w3, #0xfff00fff
  4097a4:	eor	w3, w3, w2
  4097a8:	sdiv	w0, w3, w1
  4097ac:	msub	w0, w0, w1, w3
  4097b0:	add	w0, w0, #0x6
  4097b4:	add	w3, w0, w0, lsl #2
  4097b8:	lsl	w3, w3, #2
  4097bc:	add	w3, w3, #0x1
  4097c0:	and	w3, w3, #0xfff00fff
  4097c4:	eor	w3, w3, w2
  4097c8:	sdiv	w0, w3, w1
  4097cc:	msub	w0, w0, w1, w3
  4097d0:	add	w0, w0, #0x6
  4097d4:	add	w3, w0, w0, lsl #2
  4097d8:	lsl	w3, w3, #2
  4097dc:	add	w3, w3, #0x1
  4097e0:	and	w3, w3, #0xfff00fff
  4097e4:	eor	w3, w3, w2
  4097e8:	sdiv	w0, w3, w1
  4097ec:	msub	w0, w0, w1, w3
  4097f0:	add	w0, w0, #0x6
  4097f4:	add	w3, w0, w0, lsl #2
  4097f8:	lsl	w3, w3, #2
  4097fc:	add	w3, w3, #0x1
  409800:	and	w3, w3, #0xfff00fff
  409804:	eor	w3, w3, w2
  409808:	sdiv	w0, w3, w1
  40980c:	msub	w0, w0, w1, w3
  409810:	add	w0, w0, #0x6
  409814:	add	w3, w0, w0, lsl #2
  409818:	lsl	w3, w3, #2
  40981c:	add	w3, w3, #0x1
  409820:	and	w3, w3, #0xfff00fff
  409824:	eor	w3, w3, w2
  409828:	sdiv	w0, w3, w1
  40982c:	msub	w0, w0, w1, w3
  409830:	add	w0, w0, #0x6
  409834:	add	w3, w0, w0, lsl #2
  409838:	lsl	w3, w3, #2
  40983c:	add	w3, w3, #0x1
  409840:	and	w3, w3, #0xfff00fff
  409844:	eor	w3, w3, w2
  409848:	sdiv	w0, w3, w1
  40984c:	msub	w0, w0, w1, w3
  409850:	add	w0, w0, #0x6
  409854:	add	w3, w0, w0, lsl #2
  409858:	lsl	w3, w3, #2
  40985c:	add	w3, w3, #0x1
  409860:	and	w3, w3, #0xfff00fff
  409864:	eor	w3, w3, w2
  409868:	sdiv	w0, w3, w1
  40986c:	msub	w0, w0, w1, w3
  409870:	add	w0, w0, #0x6
  409874:	add	w3, w0, w0, lsl #2
  409878:	lsl	w3, w3, #2
  40987c:	add	w3, w3, #0x1
  409880:	and	w3, w3, #0xfff00fff
  409884:	eor	w3, w3, w2
  409888:	sdiv	w0, w3, w1
  40988c:	msub	w0, w0, w1, w3
  409890:	add	w0, w0, #0x6
  409894:	add	w3, w0, w0, lsl #2
  409898:	lsl	w3, w3, #2
  40989c:	add	w3, w3, #0x1
  4098a0:	and	w3, w3, #0xfff00fff
  4098a4:	eor	w3, w3, w2
  4098a8:	sdiv	w0, w3, w1
  4098ac:	msub	w0, w0, w1, w3
  4098b0:	add	w0, w0, #0x6
  4098b4:	add	w3, w0, w0, lsl #2
  4098b8:	lsl	w3, w3, #2
  4098bc:	add	w3, w3, #0x1
  4098c0:	and	w3, w3, #0xfff00fff
  4098c4:	eor	w3, w3, w2
  4098c8:	sdiv	w0, w3, w1
  4098cc:	msub	w0, w0, w1, w3
  4098d0:	add	w0, w0, #0x6
  4098d4:	add	w3, w0, w0, lsl #2
  4098d8:	lsl	w3, w3, #2
  4098dc:	add	w3, w3, #0x1
  4098e0:	and	w3, w3, #0xfff00fff
  4098e4:	eor	w3, w3, w2
  4098e8:	sdiv	w0, w3, w1
  4098ec:	msub	w0, w0, w1, w3
  4098f0:	add	w0, w0, #0x6
  4098f4:	add	w3, w0, w0, lsl #2
  4098f8:	lsl	w3, w3, #2
  4098fc:	add	w3, w3, #0x1
  409900:	and	w3, w3, #0xfff00fff
  409904:	eor	w3, w3, w2
  409908:	sdiv	w0, w3, w1
  40990c:	msub	w0, w0, w1, w3
  409910:	add	w0, w0, #0x6
  409914:	add	w3, w0, w0, lsl #2
  409918:	lsl	w3, w3, #2
  40991c:	add	w3, w3, #0x1
  409920:	and	w3, w3, #0xfff00fff
  409924:	eor	w3, w3, w2
  409928:	sdiv	w0, w3, w1
  40992c:	msub	w0, w0, w1, w3
  409930:	add	w0, w0, #0x6
  409934:	add	w3, w0, w0, lsl #2
  409938:	lsl	w3, w3, #2
  40993c:	add	w3, w3, #0x1
  409940:	and	w3, w3, #0xfff00fff
  409944:	eor	w3, w3, w2
  409948:	sdiv	w0, w3, w1
  40994c:	msub	w0, w0, w1, w3
  409950:	add	w0, w0, #0x6
  409954:	add	w3, w0, w0, lsl #2
  409958:	lsl	w3, w3, #2
  40995c:	add	w3, w3, #0x1
  409960:	and	w3, w3, #0xfff00fff
  409964:	eor	w3, w3, w2
  409968:	sdiv	w0, w3, w1
  40996c:	msub	w0, w0, w1, w3
  409970:	add	w0, w0, #0x6
  409974:	add	w3, w0, w0, lsl #2
  409978:	lsl	w3, w3, #2
  40997c:	add	w3, w3, #0x1
  409980:	and	w3, w3, #0xfff00fff
  409984:	eor	w3, w3, w2
  409988:	sdiv	w0, w3, w1
  40998c:	msub	w0, w0, w1, w3
  409990:	add	w0, w0, #0x6
  409994:	add	w3, w0, w0, lsl #2
  409998:	lsl	w3, w3, #2
  40999c:	add	w3, w3, #0x1
  4099a0:	and	w3, w3, #0xfff00fff
  4099a4:	eor	w3, w3, w2
  4099a8:	sdiv	w0, w3, w1
  4099ac:	msub	w0, w0, w1, w3
  4099b0:	add	w0, w0, #0x6
  4099b4:	add	w3, w0, w0, lsl #2
  4099b8:	lsl	w3, w3, #2
  4099bc:	add	w3, w3, #0x1
  4099c0:	and	w3, w3, #0xfff00fff
  4099c4:	eor	w3, w3, w2
  4099c8:	sdiv	w0, w3, w1
  4099cc:	msub	w0, w0, w1, w3
  4099d0:	add	w0, w0, #0x6
  4099d4:	add	w3, w0, w0, lsl #2
  4099d8:	lsl	w3, w3, #2
  4099dc:	add	w3, w3, #0x1
  4099e0:	and	w3, w3, #0xfff00fff
  4099e4:	eor	w3, w3, w2
  4099e8:	sdiv	w0, w3, w1
  4099ec:	msub	w0, w0, w1, w3
  4099f0:	add	w0, w0, #0x6
  4099f4:	add	w3, w0, w0, lsl #2
  4099f8:	lsl	w3, w3, #2
  4099fc:	add	w3, w3, #0x1
  409a00:	and	w3, w3, #0xfff00fff
  409a04:	eor	w3, w3, w2
  409a08:	sdiv	w0, w3, w1
  409a0c:	msub	w0, w0, w1, w3
  409a10:	add	w0, w0, #0x6
  409a14:	add	w3, w0, w0, lsl #2
  409a18:	lsl	w3, w3, #2
  409a1c:	add	w3, w3, #0x1
  409a20:	and	w3, w3, #0xfff00fff
  409a24:	eor	w3, w3, w2
  409a28:	sdiv	w0, w3, w1
  409a2c:	msub	w0, w0, w1, w3
  409a30:	add	w0, w0, #0x6
  409a34:	add	w3, w0, w0, lsl #2
  409a38:	lsl	w3, w3, #2
  409a3c:	add	w3, w3, #0x1
  409a40:	and	w3, w3, #0xfff00fff
  409a44:	eor	w3, w3, w2
  409a48:	sdiv	w0, w3, w1
  409a4c:	msub	w0, w0, w1, w3
  409a50:	add	w0, w0, #0x6
  409a54:	add	w3, w0, w0, lsl #2
  409a58:	lsl	w3, w3, #2
  409a5c:	add	w3, w3, #0x1
  409a60:	and	w3, w3, #0xfff00fff
  409a64:	eor	w3, w3, w2
  409a68:	sdiv	w0, w3, w1
  409a6c:	msub	w0, w0, w1, w3
  409a70:	add	w0, w0, #0x6
  409a74:	add	w3, w0, w0, lsl #2
  409a78:	lsl	w3, w3, #2
  409a7c:	add	w3, w3, #0x1
  409a80:	and	w3, w3, #0xfff00fff
  409a84:	eor	w3, w3, w2
  409a88:	sdiv	w0, w3, w1
  409a8c:	msub	w0, w0, w1, w3
  409a90:	add	w0, w0, #0x6
  409a94:	add	w3, w0, w0, lsl #2
  409a98:	lsl	w3, w3, #2
  409a9c:	add	w3, w3, #0x1
  409aa0:	and	w3, w3, #0xfff00fff
  409aa4:	eor	w3, w3, w2
  409aa8:	sdiv	w0, w3, w1
  409aac:	msub	w0, w0, w1, w3
  409ab0:	add	w0, w0, #0x6
  409ab4:	add	w3, w0, w0, lsl #2
  409ab8:	lsl	w3, w3, #2
  409abc:	add	w3, w3, #0x1
  409ac0:	and	w3, w3, #0xfff00fff
  409ac4:	eor	w3, w3, w2
  409ac8:	sdiv	w0, w3, w1
  409acc:	msub	w0, w0, w1, w3
  409ad0:	add	w0, w0, #0x6
  409ad4:	add	w3, w0, w0, lsl #2
  409ad8:	lsl	w3, w3, #2
  409adc:	add	w3, w3, #0x1
  409ae0:	and	w3, w3, #0xfff00fff
  409ae4:	eor	w3, w3, w2
  409ae8:	sdiv	w0, w3, w1
  409aec:	msub	w0, w0, w1, w3
  409af0:	add	w0, w0, #0x6
  409af4:	add	w3, w0, w0, lsl #2
  409af8:	lsl	w3, w3, #2
  409afc:	add	w3, w3, #0x1
  409b00:	and	w3, w3, #0xfff00fff
  409b04:	eor	w3, w3, w2
  409b08:	sdiv	w0, w3, w1
  409b0c:	msub	w0, w0, w1, w3
  409b10:	add	w0, w0, #0x6
  409b14:	add	w3, w0, w0, lsl #2
  409b18:	lsl	w3, w3, #2
  409b1c:	add	w3, w3, #0x1
  409b20:	and	w3, w3, #0xfff00fff
  409b24:	eor	w3, w3, w2
  409b28:	sdiv	w0, w3, w1
  409b2c:	msub	w0, w0, w1, w3
  409b30:	add	w0, w0, #0x6
  409b34:	add	w3, w0, w0, lsl #2
  409b38:	lsl	w3, w3, #2
  409b3c:	add	w3, w3, #0x1
  409b40:	and	w3, w3, #0xfff00fff
  409b44:	eor	w3, w3, w2
  409b48:	sdiv	w0, w3, w1
  409b4c:	msub	w0, w0, w1, w3
  409b50:	add	w0, w0, #0x6
  409b54:	add	w3, w0, w0, lsl #2
  409b58:	lsl	w3, w3, #2
  409b5c:	add	w3, w3, #0x1
  409b60:	and	w3, w3, #0xfff00fff
  409b64:	eor	w3, w3, w2
  409b68:	sdiv	w0, w3, w1
  409b6c:	msub	w0, w0, w1, w3
  409b70:	add	w0, w0, #0x6
  409b74:	add	w3, w0, w0, lsl #2
  409b78:	lsl	w3, w3, #2
  409b7c:	add	w3, w3, #0x1
  409b80:	and	w3, w3, #0xfff00fff
  409b84:	eor	w3, w3, w2
  409b88:	sdiv	w0, w3, w1
  409b8c:	msub	w0, w0, w1, w3
  409b90:	add	w0, w0, #0x6
  409b94:	add	w3, w0, w0, lsl #2
  409b98:	lsl	w3, w3, #2
  409b9c:	add	w3, w3, #0x1
  409ba0:	and	w3, w3, #0xfff00fff
  409ba4:	eor	w3, w3, w2
  409ba8:	sdiv	w0, w3, w1
  409bac:	msub	w0, w0, w1, w3
  409bb0:	add	w0, w0, #0x6
  409bb4:	add	w3, w0, w0, lsl #2
  409bb8:	lsl	w3, w3, #2
  409bbc:	add	w3, w3, #0x1
  409bc0:	and	w3, w3, #0xfff00fff
  409bc4:	eor	w3, w3, w2
  409bc8:	sdiv	w0, w3, w1
  409bcc:	msub	w0, w0, w1, w3
  409bd0:	add	w0, w0, #0x6
  409bd4:	add	w3, w0, w0, lsl #2
  409bd8:	lsl	w3, w3, #2
  409bdc:	add	w3, w3, #0x1
  409be0:	and	w3, w3, #0xfff00fff
  409be4:	eor	w3, w3, w2
  409be8:	sdiv	w0, w3, w1
  409bec:	msub	w0, w0, w1, w3
  409bf0:	add	w0, w0, #0x6
  409bf4:	add	w3, w0, w0, lsl #2
  409bf8:	lsl	w3, w3, #2
  409bfc:	add	w3, w3, #0x1
  409c00:	and	w3, w3, #0xfff00fff
  409c04:	eor	w3, w3, w2
  409c08:	sdiv	w0, w3, w1
  409c0c:	msub	w0, w0, w1, w3
  409c10:	add	w0, w0, #0x6
  409c14:	add	w3, w0, w0, lsl #2
  409c18:	lsl	w3, w3, #2
  409c1c:	add	w3, w3, #0x1
  409c20:	and	w3, w3, #0xfff00fff
  409c24:	eor	w3, w3, w2
  409c28:	sdiv	w0, w3, w1
  409c2c:	msub	w0, w0, w1, w3
  409c30:	add	w0, w0, #0x6
  409c34:	add	w3, w0, w0, lsl #2
  409c38:	lsl	w3, w3, #2
  409c3c:	add	w3, w3, #0x1
  409c40:	and	w3, w3, #0xfff00fff
  409c44:	eor	w3, w3, w2
  409c48:	sdiv	w0, w3, w1
  409c4c:	msub	w0, w0, w1, w3
  409c50:	add	w0, w0, #0x6
  409c54:	add	w3, w0, w0, lsl #2
  409c58:	lsl	w3, w3, #2
  409c5c:	add	w3, w3, #0x1
  409c60:	and	w3, w3, #0xfff00fff
  409c64:	eor	w3, w3, w2
  409c68:	sdiv	w0, w3, w1
  409c6c:	msub	w0, w0, w1, w3
  409c70:	add	w0, w0, #0x6
  409c74:	add	w3, w0, w0, lsl #2
  409c78:	lsl	w3, w3, #2
  409c7c:	add	w3, w3, #0x1
  409c80:	and	w3, w3, #0xfff00fff
  409c84:	eor	w3, w3, w2
  409c88:	sdiv	w0, w3, w1
  409c8c:	msub	w0, w0, w1, w3
  409c90:	add	w0, w0, #0x6
  409c94:	add	w3, w0, w0, lsl #2
  409c98:	lsl	w3, w3, #2
  409c9c:	add	w3, w3, #0x1
  409ca0:	and	w3, w3, #0xfff00fff
  409ca4:	eor	w3, w3, w2
  409ca8:	sdiv	w0, w3, w1
  409cac:	msub	w0, w0, w1, w3
  409cb0:	add	w0, w0, #0x6
  409cb4:	add	w3, w0, w0, lsl #2
  409cb8:	lsl	w3, w3, #2
  409cbc:	add	w3, w3, #0x1
  409cc0:	and	w3, w3, #0xfff00fff
  409cc4:	eor	w3, w3, w2
  409cc8:	sdiv	w0, w3, w1
  409ccc:	msub	w0, w0, w1, w3
  409cd0:	add	w0, w0, #0x6
  409cd4:	add	w3, w0, w0, lsl #2
  409cd8:	lsl	w3, w3, #2
  409cdc:	add	w3, w3, #0x1
  409ce0:	and	w3, w3, #0xfff00fff
  409ce4:	eor	w3, w3, w2
  409ce8:	sdiv	w0, w3, w1
  409cec:	msub	w0, w0, w1, w3
  409cf0:	add	w0, w0, #0x6
  409cf4:	add	w3, w0, w0, lsl #2
  409cf8:	lsl	w3, w3, #2
  409cfc:	add	w3, w3, #0x1
  409d00:	and	w3, w3, #0xfff00fff
  409d04:	eor	w3, w3, w2
  409d08:	sdiv	w0, w3, w1
  409d0c:	msub	w0, w0, w1, w3
  409d10:	add	w0, w0, #0x6
  409d14:	add	w3, w0, w0, lsl #2
  409d18:	lsl	w3, w3, #2
  409d1c:	add	w3, w3, #0x1
  409d20:	and	w3, w3, #0xfff00fff
  409d24:	eor	w3, w3, w2
  409d28:	sdiv	w0, w3, w1
  409d2c:	msub	w0, w0, w1, w3
  409d30:	add	w0, w0, #0x6
  409d34:	add	w3, w0, w0, lsl #2
  409d38:	lsl	w3, w3, #2
  409d3c:	add	w3, w3, #0x1
  409d40:	and	w3, w3, #0xfff00fff
  409d44:	eor	w3, w3, w2
  409d48:	sdiv	w0, w3, w1
  409d4c:	msub	w0, w0, w1, w3
  409d50:	add	w0, w0, #0x6
  409d54:	add	w3, w0, w0, lsl #2
  409d58:	lsl	w3, w3, #2
  409d5c:	add	w3, w3, #0x1
  409d60:	and	w3, w3, #0xfff00fff
  409d64:	eor	w3, w3, w2
  409d68:	sdiv	w0, w3, w1
  409d6c:	msub	w0, w0, w1, w3
  409d70:	add	w0, w0, #0x6
  409d74:	add	w3, w0, w0, lsl #2
  409d78:	lsl	w3, w3, #2
  409d7c:	add	w3, w3, #0x1
  409d80:	and	w3, w3, #0xfff00fff
  409d84:	eor	w3, w3, w2
  409d88:	sdiv	w0, w3, w1
  409d8c:	msub	w0, w0, w1, w3
  409d90:	add	w0, w0, #0x6
  409d94:	add	w3, w0, w0, lsl #2
  409d98:	lsl	w3, w3, #2
  409d9c:	add	w3, w3, #0x1
  409da0:	and	w3, w3, #0xfff00fff
  409da4:	eor	w3, w3, w2
  409da8:	sdiv	w0, w3, w1
  409dac:	msub	w0, w0, w1, w3
  409db0:	add	w0, w0, #0x6
  409db4:	add	w3, w0, w0, lsl #2
  409db8:	lsl	w3, w3, #2
  409dbc:	add	w3, w3, #0x1
  409dc0:	and	w3, w3, #0xfff00fff
  409dc4:	eor	w3, w3, w2
  409dc8:	sdiv	w0, w3, w1
  409dcc:	msub	w0, w0, w1, w3
  409dd0:	add	w0, w0, #0x6
  409dd4:	add	w3, w0, w0, lsl #2
  409dd8:	lsl	w3, w3, #2
  409ddc:	add	w3, w3, #0x1
  409de0:	and	w3, w3, #0xfff00fff
  409de4:	eor	w3, w3, w2
  409de8:	sdiv	w0, w3, w1
  409dec:	msub	w0, w0, w1, w3
  409df0:	add	w0, w0, #0x6
  409df4:	add	w3, w0, w0, lsl #2
  409df8:	lsl	w3, w3, #2
  409dfc:	add	w3, w3, #0x1
  409e00:	and	w3, w3, #0xfff00fff
  409e04:	eor	w3, w3, w2
  409e08:	sdiv	w0, w3, w1
  409e0c:	msub	w0, w0, w1, w3
  409e10:	add	w0, w0, #0x6
  409e14:	add	w3, w0, w0, lsl #2
  409e18:	lsl	w3, w3, #2
  409e1c:	add	w3, w3, #0x1
  409e20:	and	w3, w3, #0xfff00fff
  409e24:	eor	w3, w3, w2
  409e28:	sdiv	w0, w3, w1
  409e2c:	msub	w0, w0, w1, w3
  409e30:	add	w0, w0, #0x6
  409e34:	add	w3, w0, w0, lsl #2
  409e38:	lsl	w3, w3, #2
  409e3c:	add	w3, w3, #0x1
  409e40:	and	w3, w3, #0xfff00fff
  409e44:	eor	w3, w3, w2
  409e48:	sdiv	w0, w3, w1
  409e4c:	msub	w0, w0, w1, w3
  409e50:	add	w0, w0, #0x6
  409e54:	add	w3, w0, w0, lsl #2
  409e58:	lsl	w3, w3, #2
  409e5c:	add	w3, w3, #0x1
  409e60:	and	w3, w3, #0xfff00fff
  409e64:	eor	w3, w3, w2
  409e68:	sdiv	w0, w3, w1
  409e6c:	msub	w0, w0, w1, w3
  409e70:	add	w0, w0, #0x6
  409e74:	add	w3, w0, w0, lsl #2
  409e78:	lsl	w3, w3, #2
  409e7c:	add	w3, w3, #0x1
  409e80:	and	w3, w3, #0xfff00fff
  409e84:	eor	w3, w3, w2
  409e88:	sdiv	w0, w3, w1
  409e8c:	msub	w0, w0, w1, w3
  409e90:	add	w0, w0, #0x6
  409e94:	add	w3, w0, w0, lsl #2
  409e98:	lsl	w3, w3, #2
  409e9c:	add	w3, w3, #0x1
  409ea0:	and	w3, w3, #0xfff00fff
  409ea4:	eor	w3, w3, w2
  409ea8:	sdiv	w0, w3, w1
  409eac:	msub	w0, w0, w1, w3
  409eb0:	add	w0, w0, #0x6
  409eb4:	add	w3, w0, w0, lsl #2
  409eb8:	lsl	w3, w3, #2
  409ebc:	add	w3, w3, #0x1
  409ec0:	and	w3, w3, #0xfff00fff
  409ec4:	eor	w3, w3, w2
  409ec8:	sdiv	w0, w3, w1
  409ecc:	msub	w0, w0, w1, w3
  409ed0:	add	w0, w0, #0x6
  409ed4:	add	w3, w0, w0, lsl #2
  409ed8:	lsl	w3, w3, #2
  409edc:	add	w3, w3, #0x1
  409ee0:	and	w3, w3, #0xfff00fff
  409ee4:	eor	w3, w3, w2
  409ee8:	sdiv	w0, w3, w1
  409eec:	msub	w0, w0, w1, w3
  409ef0:	add	w0, w0, #0x6
  409ef4:	add	w3, w0, w0, lsl #2
  409ef8:	lsl	w3, w3, #2
  409efc:	add	w3, w3, #0x1
  409f00:	and	w3, w3, #0xfff00fff
  409f04:	eor	w3, w3, w2
  409f08:	sdiv	w0, w3, w1
  409f0c:	msub	w0, w0, w1, w3
  409f10:	add	w0, w0, #0x6
  409f14:	add	w3, w0, w0, lsl #2
  409f18:	lsl	w3, w3, #2
  409f1c:	add	w3, w3, #0x1
  409f20:	and	w3, w3, #0xfff00fff
  409f24:	eor	w3, w3, w2
  409f28:	sdiv	w0, w3, w1
  409f2c:	msub	w0, w0, w1, w3
  409f30:	add	w0, w0, #0x6
  409f34:	add	w3, w0, w0, lsl #2
  409f38:	lsl	w3, w3, #2
  409f3c:	add	w3, w3, #0x1
  409f40:	and	w3, w3, #0xfff00fff
  409f44:	eor	w3, w3, w2
  409f48:	sdiv	w0, w3, w1
  409f4c:	msub	w0, w0, w1, w3
  409f50:	add	w0, w0, #0x6
  409f54:	add	w3, w0, w0, lsl #2
  409f58:	lsl	w3, w3, #2
  409f5c:	add	w3, w3, #0x1
  409f60:	and	w3, w3, #0xfff00fff
  409f64:	eor	w3, w3, w2
  409f68:	sdiv	w0, w3, w1
  409f6c:	msub	w0, w0, w1, w3
  409f70:	add	w0, w0, #0x6
  409f74:	add	w3, w0, w0, lsl #2
  409f78:	lsl	w3, w3, #2
  409f7c:	add	w3, w3, #0x1
  409f80:	and	w3, w3, #0xfff00fff
  409f84:	eor	w3, w3, w2
  409f88:	sdiv	w0, w3, w1
  409f8c:	msub	w0, w0, w1, w3
  409f90:	add	w0, w0, #0x6
  409f94:	add	w3, w0, w0, lsl #2
  409f98:	lsl	w3, w3, #2
  409f9c:	add	w3, w3, #0x1
  409fa0:	and	w3, w3, #0xfff00fff
  409fa4:	eor	w3, w3, w2
  409fa8:	sdiv	w0, w3, w1
  409fac:	msub	w0, w0, w1, w3
  409fb0:	add	w0, w0, #0x6
  409fb4:	add	w3, w0, w0, lsl #2
  409fb8:	lsl	w3, w3, #2
  409fbc:	add	w3, w3, #0x1
  409fc0:	and	w3, w3, #0xfff00fff
  409fc4:	eor	w3, w3, w2
  409fc8:	sdiv	w0, w3, w1
  409fcc:	msub	w0, w0, w1, w3
  409fd0:	add	w0, w0, #0x6
  409fd4:	add	w3, w0, w0, lsl #2
  409fd8:	lsl	w3, w3, #2
  409fdc:	add	w3, w3, #0x1
  409fe0:	and	w3, w3, #0xfff00fff
  409fe4:	eor	w3, w3, w2
  409fe8:	sdiv	w0, w3, w1
  409fec:	msub	w0, w0, w1, w3
  409ff0:	add	w0, w0, #0x6
  409ff4:	add	w3, w0, w0, lsl #2
  409ff8:	lsl	w3, w3, #2
  409ffc:	add	w3, w3, #0x1
  40a000:	and	w3, w3, #0xfff00fff
  40a004:	eor	w3, w3, w2
  40a008:	sdiv	w0, w3, w1
  40a00c:	msub	w0, w0, w1, w3
  40a010:	add	w0, w0, #0x6
  40a014:	add	w3, w0, w0, lsl #2
  40a018:	lsl	w3, w3, #2
  40a01c:	add	w3, w3, #0x1
  40a020:	and	w3, w3, #0xfff00fff
  40a024:	eor	w3, w3, w2
  40a028:	sdiv	w0, w3, w1
  40a02c:	msub	w0, w0, w1, w3
  40a030:	add	w0, w0, #0x6
  40a034:	add	w3, w0, w0, lsl #2
  40a038:	lsl	w3, w3, #2
  40a03c:	add	w3, w3, #0x1
  40a040:	and	w3, w3, #0xfff00fff
  40a044:	eor	w3, w3, w2
  40a048:	sdiv	w0, w3, w1
  40a04c:	msub	w0, w0, w1, w3
  40a050:	add	w0, w0, #0x6
  40a054:	add	w3, w0, w0, lsl #2
  40a058:	lsl	w3, w3, #2
  40a05c:	add	w3, w3, #0x1
  40a060:	and	w3, w3, #0xfff00fff
  40a064:	eor	w3, w3, w2
  40a068:	sdiv	w0, w3, w1
  40a06c:	msub	w0, w0, w1, w3
  40a070:	add	w0, w0, #0x6
  40a074:	add	w3, w0, w0, lsl #2
  40a078:	lsl	w3, w3, #2
  40a07c:	add	w3, w3, #0x1
  40a080:	and	w3, w3, #0xfff00fff
  40a084:	eor	w3, w3, w2
  40a088:	sdiv	w0, w3, w1
  40a08c:	msub	w0, w0, w1, w3
  40a090:	add	w0, w0, #0x6
  40a094:	add	w3, w0, w0, lsl #2
  40a098:	lsl	w3, w3, #2
  40a09c:	add	w3, w3, #0x1
  40a0a0:	and	w3, w3, #0xfff00fff
  40a0a4:	eor	w3, w3, w2
  40a0a8:	sdiv	w0, w3, w1
  40a0ac:	msub	w0, w0, w1, w3
  40a0b0:	add	w0, w0, #0x6
  40a0b4:	add	w3, w0, w0, lsl #2
  40a0b8:	lsl	w3, w3, #2
  40a0bc:	add	w3, w3, #0x1
  40a0c0:	and	w3, w3, #0xfff00fff
  40a0c4:	eor	w3, w3, w2
  40a0c8:	sdiv	w0, w3, w1
  40a0cc:	msub	w0, w0, w1, w3
  40a0d0:	add	w0, w0, #0x6
  40a0d4:	add	w3, w0, w0, lsl #2
  40a0d8:	lsl	w3, w3, #2
  40a0dc:	add	w3, w3, #0x1
  40a0e0:	and	w3, w3, #0xfff00fff
  40a0e4:	eor	w3, w3, w2
  40a0e8:	sdiv	w0, w3, w1
  40a0ec:	msub	w0, w0, w1, w3
  40a0f0:	add	w0, w0, #0x6
  40a0f4:	add	w3, w0, w0, lsl #2
  40a0f8:	lsl	w3, w3, #2
  40a0fc:	add	w3, w3, #0x1
  40a100:	and	w3, w3, #0xfff00fff
  40a104:	eor	w3, w3, w2
  40a108:	sdiv	w0, w3, w1
  40a10c:	msub	w0, w0, w1, w3
  40a110:	add	w0, w0, #0x6
  40a114:	add	w3, w0, w0, lsl #2
  40a118:	lsl	w3, w3, #2
  40a11c:	add	w3, w3, #0x1
  40a120:	and	w3, w3, #0xfff00fff
  40a124:	eor	w3, w3, w2
  40a128:	sdiv	w0, w3, w1
  40a12c:	msub	w0, w0, w1, w3
  40a130:	add	w0, w0, #0x6
  40a134:	add	w3, w0, w0, lsl #2
  40a138:	lsl	w3, w3, #2
  40a13c:	add	w3, w3, #0x1
  40a140:	and	w3, w3, #0xfff00fff
  40a144:	eor	w3, w3, w2
  40a148:	sdiv	w0, w3, w1
  40a14c:	msub	w0, w0, w1, w3
  40a150:	add	w0, w0, #0x6
  40a154:	add	w3, w0, w0, lsl #2
  40a158:	lsl	w3, w3, #2
  40a15c:	add	w3, w3, #0x1
  40a160:	and	w3, w3, #0xfff00fff
  40a164:	eor	w3, w3, w2
  40a168:	sdiv	w0, w3, w1
  40a16c:	msub	w0, w0, w1, w3
  40a170:	add	w0, w0, #0x6
  40a174:	add	w3, w0, w0, lsl #2
  40a178:	lsl	w3, w3, #2
  40a17c:	add	w3, w3, #0x1
  40a180:	and	w3, w3, #0xfff00fff
  40a184:	eor	w3, w3, w2
  40a188:	sdiv	w0, w3, w1
  40a18c:	msub	w0, w0, w1, w3
  40a190:	add	w0, w0, #0x6
  40a194:	add	w3, w0, w0, lsl #2
  40a198:	lsl	w3, w3, #2
  40a19c:	add	w3, w3, #0x1
  40a1a0:	and	w3, w3, #0xfff00fff
  40a1a4:	eor	w3, w3, w2
  40a1a8:	sdiv	w0, w3, w1
  40a1ac:	msub	w0, w0, w1, w3
  40a1b0:	add	w0, w0, #0x6
  40a1b4:	add	w3, w0, w0, lsl #2
  40a1b8:	lsl	w3, w3, #2
  40a1bc:	add	w3, w3, #0x1
  40a1c0:	and	w3, w3, #0xfff00fff
  40a1c4:	eor	w3, w3, w2
  40a1c8:	sdiv	w0, w3, w1
  40a1cc:	msub	w0, w0, w1, w3
  40a1d0:	add	w0, w0, #0x6
  40a1d4:	add	w3, w0, w0, lsl #2
  40a1d8:	lsl	w3, w3, #2
  40a1dc:	add	w3, w3, #0x1
  40a1e0:	and	w3, w3, #0xfff00fff
  40a1e4:	eor	w3, w3, w2
  40a1e8:	sdiv	w0, w3, w1
  40a1ec:	msub	w0, w0, w1, w3
  40a1f0:	add	w0, w0, #0x6
  40a1f4:	add	w3, w0, w0, lsl #2
  40a1f8:	lsl	w3, w3, #2
  40a1fc:	add	w3, w3, #0x1
  40a200:	and	w3, w3, #0xfff00fff
  40a204:	eor	w3, w3, w2
  40a208:	sdiv	w0, w3, w1
  40a20c:	msub	w0, w0, w1, w3
  40a210:	add	w0, w0, #0x6
  40a214:	add	w3, w0, w0, lsl #2
  40a218:	lsl	w3, w3, #2
  40a21c:	add	w3, w3, #0x1
  40a220:	and	w3, w3, #0xfff00fff
  40a224:	eor	w3, w3, w2
  40a228:	sdiv	w0, w3, w1
  40a22c:	msub	w0, w0, w1, w3
  40a230:	add	w0, w0, #0x6
  40a234:	add	w3, w0, w0, lsl #2
  40a238:	lsl	w3, w3, #2
  40a23c:	add	w3, w3, #0x1
  40a240:	and	w3, w3, #0xfff00fff
  40a244:	eor	w3, w3, w2
  40a248:	sdiv	w0, w3, w1
  40a24c:	msub	w0, w0, w1, w3
  40a250:	add	w0, w0, #0x6
  40a254:	add	w3, w0, w0, lsl #2
  40a258:	lsl	w3, w3, #2
  40a25c:	add	w3, w3, #0x1
  40a260:	and	w3, w3, #0xfff00fff
  40a264:	eor	w3, w3, w2
  40a268:	sdiv	w0, w3, w1
  40a26c:	msub	w0, w0, w1, w3
  40a270:	add	w0, w0, #0x6
  40a274:	add	w3, w0, w0, lsl #2
  40a278:	lsl	w3, w3, #2
  40a27c:	add	w3, w3, #0x1
  40a280:	and	w3, w3, #0xfff00fff
  40a284:	eor	w3, w3, w2
  40a288:	sdiv	w0, w3, w1
  40a28c:	msub	w0, w0, w1, w3
  40a290:	add	w0, w0, #0x6
  40a294:	add	w3, w0, w0, lsl #2
  40a298:	lsl	w3, w3, #2
  40a29c:	add	w3, w3, #0x1
  40a2a0:	and	w3, w3, #0xfff00fff
  40a2a4:	eor	w3, w3, w2
  40a2a8:	sdiv	w0, w3, w1
  40a2ac:	msub	w0, w0, w1, w3
  40a2b0:	add	w0, w0, #0x6
  40a2b4:	add	w3, w0, w0, lsl #2
  40a2b8:	lsl	w3, w3, #2
  40a2bc:	add	w3, w3, #0x1
  40a2c0:	and	w3, w3, #0xfff00fff
  40a2c4:	eor	w3, w3, w2
  40a2c8:	sdiv	w0, w3, w1
  40a2cc:	msub	w0, w0, w1, w3
  40a2d0:	add	w0, w0, #0x6
  40a2d4:	add	w3, w0, w0, lsl #2
  40a2d8:	lsl	w3, w3, #2
  40a2dc:	add	w3, w3, #0x1
  40a2e0:	and	w3, w3, #0xfff00fff
  40a2e4:	eor	w3, w3, w2
  40a2e8:	sdiv	w0, w3, w1
  40a2ec:	msub	w0, w0, w1, w3
  40a2f0:	add	w0, w0, #0x6
  40a2f4:	add	w3, w0, w0, lsl #2
  40a2f8:	lsl	w3, w3, #2
  40a2fc:	add	w3, w3, #0x1
  40a300:	and	w3, w3, #0xfff00fff
  40a304:	eor	w3, w3, w2
  40a308:	sdiv	w0, w3, w1
  40a30c:	msub	w0, w0, w1, w3
  40a310:	add	w0, w0, #0x6
  40a314:	add	w3, w0, w0, lsl #2
  40a318:	lsl	w3, w3, #2
  40a31c:	add	w3, w3, #0x1
  40a320:	and	w3, w3, #0xfff00fff
  40a324:	eor	w3, w3, w2
  40a328:	sdiv	w0, w3, w1
  40a32c:	msub	w0, w0, w1, w3
  40a330:	add	w0, w0, #0x6
  40a334:	add	w3, w0, w0, lsl #2
  40a338:	lsl	w3, w3, #2
  40a33c:	add	w3, w3, #0x1
  40a340:	and	w3, w3, #0xfff00fff
  40a344:	eor	w3, w3, w2
  40a348:	sdiv	w0, w3, w1
  40a34c:	msub	w0, w0, w1, w3
  40a350:	add	w0, w0, #0x6
  40a354:	add	w3, w0, w0, lsl #2
  40a358:	lsl	w3, w3, #2
  40a35c:	add	w3, w3, #0x1
  40a360:	and	w3, w3, #0xfff00fff
  40a364:	eor	w3, w3, w2
  40a368:	sdiv	w0, w3, w1
  40a36c:	msub	w0, w0, w1, w3
  40a370:	add	w0, w0, #0x6
  40a374:	add	w3, w0, w0, lsl #2
  40a378:	lsl	w3, w3, #2
  40a37c:	add	w3, w3, #0x1
  40a380:	and	w3, w3, #0xfff00fff
  40a384:	eor	w3, w3, w2
  40a388:	sdiv	w0, w3, w1
  40a38c:	msub	w0, w0, w1, w3
  40a390:	add	w0, w0, #0x6
  40a394:	add	w3, w0, w0, lsl #2
  40a398:	lsl	w3, w3, #2
  40a39c:	add	w3, w3, #0x1
  40a3a0:	and	w3, w3, #0xfff00fff
  40a3a4:	eor	w3, w3, w2
  40a3a8:	sdiv	w0, w3, w1
  40a3ac:	msub	w0, w0, w1, w3
  40a3b0:	add	w0, w0, #0x6
  40a3b4:	add	w3, w0, w0, lsl #2
  40a3b8:	lsl	w3, w3, #2
  40a3bc:	add	w3, w3, #0x1
  40a3c0:	and	w3, w3, #0xfff00fff
  40a3c4:	eor	w3, w3, w2
  40a3c8:	sdiv	w0, w3, w1
  40a3cc:	msub	w0, w0, w1, w3
  40a3d0:	add	w0, w0, #0x6
  40a3d4:	add	w3, w0, w0, lsl #2
  40a3d8:	lsl	w3, w3, #2
  40a3dc:	add	w3, w3, #0x1
  40a3e0:	and	w3, w3, #0xfff00fff
  40a3e4:	eor	w3, w3, w2
  40a3e8:	sdiv	w0, w3, w1
  40a3ec:	msub	w0, w0, w1, w3
  40a3f0:	add	w0, w0, #0x6
  40a3f4:	add	w3, w0, w0, lsl #2
  40a3f8:	lsl	w3, w3, #2
  40a3fc:	add	w3, w3, #0x1
  40a400:	and	w3, w3, #0xfff00fff
  40a404:	eor	w3, w3, w2
  40a408:	sdiv	w0, w3, w1
  40a40c:	msub	w0, w0, w1, w3
  40a410:	add	w0, w0, #0x6
  40a414:	add	w3, w0, w0, lsl #2
  40a418:	lsl	w3, w3, #2
  40a41c:	add	w3, w3, #0x1
  40a420:	and	w3, w3, #0xfff00fff
  40a424:	eor	w3, w3, w2
  40a428:	sdiv	w0, w3, w1
  40a42c:	msub	w0, w0, w1, w3
  40a430:	add	w0, w0, #0x6
  40a434:	add	w3, w0, w0, lsl #2
  40a438:	lsl	w3, w3, #2
  40a43c:	add	w3, w3, #0x1
  40a440:	and	w3, w3, #0xfff00fff
  40a444:	eor	w3, w3, w2
  40a448:	sdiv	w0, w3, w1
  40a44c:	msub	w0, w0, w1, w3
  40a450:	add	w0, w0, #0x6
  40a454:	add	w3, w0, w0, lsl #2
  40a458:	lsl	w3, w3, #2
  40a45c:	add	w3, w3, #0x1
  40a460:	and	w3, w3, #0xfff00fff
  40a464:	eor	w3, w3, w2
  40a468:	sdiv	w0, w3, w1
  40a46c:	msub	w0, w0, w1, w3
  40a470:	add	w0, w0, #0x6
  40a474:	add	w3, w0, w0, lsl #2
  40a478:	lsl	w3, w3, #2
  40a47c:	add	w3, w3, #0x1
  40a480:	and	w3, w3, #0xfff00fff
  40a484:	eor	w3, w3, w2
  40a488:	sdiv	w0, w3, w1
  40a48c:	msub	w0, w0, w1, w3
  40a490:	add	w0, w0, #0x6
  40a494:	add	w3, w0, w0, lsl #2
  40a498:	lsl	w3, w3, #2
  40a49c:	add	w3, w3, #0x1
  40a4a0:	and	w3, w3, #0xfff00fff
  40a4a4:	eor	w3, w3, w2
  40a4a8:	sdiv	w0, w3, w1
  40a4ac:	msub	w0, w0, w1, w3
  40a4b0:	add	w0, w0, #0x6
  40a4b4:	add	w3, w0, w0, lsl #2
  40a4b8:	lsl	w3, w3, #2
  40a4bc:	add	w3, w3, #0x1
  40a4c0:	and	w3, w3, #0xfff00fff
  40a4c4:	eor	w3, w3, w2
  40a4c8:	sdiv	w0, w3, w1
  40a4cc:	msub	w0, w0, w1, w3
  40a4d0:	add	w0, w0, #0x6
  40a4d4:	add	w3, w0, w0, lsl #2
  40a4d8:	lsl	w3, w3, #2
  40a4dc:	add	w3, w3, #0x1
  40a4e0:	and	w3, w3, #0xfff00fff
  40a4e4:	eor	w3, w3, w2
  40a4e8:	sdiv	w0, w3, w1
  40a4ec:	msub	w0, w0, w1, w3
  40a4f0:	add	w0, w0, #0x6
  40a4f4:	add	w3, w0, w0, lsl #2
  40a4f8:	lsl	w3, w3, #2
  40a4fc:	add	w3, w3, #0x1
  40a500:	and	w3, w3, #0xfff00fff
  40a504:	eor	w3, w3, w2
  40a508:	sdiv	w0, w3, w1
  40a50c:	msub	w0, w0, w1, w3
  40a510:	add	w0, w0, #0x6
  40a514:	add	w3, w0, w0, lsl #2
  40a518:	lsl	w3, w3, #2
  40a51c:	add	w3, w3, #0x1
  40a520:	and	w3, w3, #0xfff00fff
  40a524:	eor	w3, w3, w2
  40a528:	sdiv	w0, w3, w1
  40a52c:	msub	w0, w0, w1, w3
  40a530:	add	w0, w0, #0x6
  40a534:	add	w3, w0, w0, lsl #2
  40a538:	lsl	w3, w3, #2
  40a53c:	add	w3, w3, #0x1
  40a540:	and	w3, w3, #0xfff00fff
  40a544:	eor	w3, w3, w2
  40a548:	sdiv	w0, w3, w1
  40a54c:	msub	w0, w0, w1, w3
  40a550:	add	w0, w0, #0x6
  40a554:	add	w3, w0, w0, lsl #2
  40a558:	lsl	w3, w3, #2
  40a55c:	add	w3, w3, #0x1
  40a560:	and	w3, w3, #0xfff00fff
  40a564:	eor	w3, w3, w2
  40a568:	sdiv	w0, w3, w1
  40a56c:	msub	w0, w0, w1, w3
  40a570:	add	w0, w0, #0x6
  40a574:	add	w3, w0, w0, lsl #2
  40a578:	lsl	w3, w3, #2
  40a57c:	add	w3, w3, #0x1
  40a580:	and	w3, w3, #0xfff00fff
  40a584:	eor	w3, w3, w2
  40a588:	sdiv	w0, w3, w1
  40a58c:	msub	w0, w0, w1, w3
  40a590:	add	w0, w0, #0x6
  40a594:	add	w3, w0, w0, lsl #2
  40a598:	lsl	w3, w3, #2
  40a59c:	add	w3, w3, #0x1
  40a5a0:	and	w3, w3, #0xfff00fff
  40a5a4:	eor	w3, w3, w2
  40a5a8:	sdiv	w0, w3, w1
  40a5ac:	msub	w0, w0, w1, w3
  40a5b0:	add	w0, w0, #0x6
  40a5b4:	add	w3, w0, w0, lsl #2
  40a5b8:	lsl	w3, w3, #2
  40a5bc:	add	w3, w3, #0x1
  40a5c0:	and	w3, w3, #0xfff00fff
  40a5c4:	eor	w3, w3, w2
  40a5c8:	sdiv	w0, w3, w1
  40a5cc:	msub	w0, w0, w1, w3
  40a5d0:	add	w0, w0, #0x6
  40a5d4:	add	w3, w0, w0, lsl #2
  40a5d8:	lsl	w3, w3, #2
  40a5dc:	add	w3, w3, #0x1
  40a5e0:	and	w3, w3, #0xfff00fff
  40a5e4:	eor	w3, w3, w2
  40a5e8:	sdiv	w0, w3, w1
  40a5ec:	msub	w0, w0, w1, w3
  40a5f0:	add	w0, w0, #0x6
  40a5f4:	add	w3, w0, w0, lsl #2
  40a5f8:	lsl	w3, w3, #2
  40a5fc:	add	w3, w3, #0x1
  40a600:	and	w3, w3, #0xfff00fff
  40a604:	eor	w3, w3, w2
  40a608:	sdiv	w0, w3, w1
  40a60c:	msub	w0, w0, w1, w3
  40a610:	add	w0, w0, #0x6
  40a614:	add	w3, w0, w0, lsl #2
  40a618:	lsl	w3, w3, #2
  40a61c:	add	w3, w3, #0x1
  40a620:	and	w3, w3, #0xfff00fff
  40a624:	eor	w3, w3, w2
  40a628:	sdiv	w0, w3, w1
  40a62c:	msub	w0, w0, w1, w3
  40a630:	add	w0, w0, #0x6
  40a634:	add	w3, w0, w0, lsl #2
  40a638:	lsl	w3, w3, #2
  40a63c:	add	w3, w3, #0x1
  40a640:	and	w3, w3, #0xfff00fff
  40a644:	eor	w3, w3, w2
  40a648:	sdiv	w0, w3, w1
  40a64c:	msub	w0, w0, w1, w3
  40a650:	add	w0, w0, #0x6
  40a654:	add	w3, w0, w0, lsl #2
  40a658:	lsl	w3, w3, #2
  40a65c:	add	w3, w3, #0x1
  40a660:	and	w3, w3, #0xfff00fff
  40a664:	eor	w3, w3, w2
  40a668:	sdiv	w0, w3, w1
  40a66c:	msub	w0, w0, w1, w3
  40a670:	add	w0, w0, #0x6
  40a674:	add	w3, w0, w0, lsl #2
  40a678:	lsl	w3, w3, #2
  40a67c:	add	w3, w3, #0x1
  40a680:	and	w3, w3, #0xfff00fff
  40a684:	eor	w3, w3, w2
  40a688:	sdiv	w0, w3, w1
  40a68c:	msub	w0, w0, w1, w3
  40a690:	add	w0, w0, #0x6
  40a694:	add	w3, w0, w0, lsl #2
  40a698:	lsl	w3, w3, #2
  40a69c:	add	w3, w3, #0x1
  40a6a0:	and	w3, w3, #0xfff00fff
  40a6a4:	eor	w3, w3, w2
  40a6a8:	sdiv	w0, w3, w1
  40a6ac:	msub	w0, w0, w1, w3
  40a6b0:	add	w0, w0, #0x6
  40a6b4:	add	w3, w0, w0, lsl #2
  40a6b8:	lsl	w3, w3, #2
  40a6bc:	add	w3, w3, #0x1
  40a6c0:	and	w3, w3, #0xfff00fff
  40a6c4:	eor	w3, w3, w2
  40a6c8:	sdiv	w0, w3, w1
  40a6cc:	msub	w0, w0, w1, w3
  40a6d0:	add	w0, w0, #0x6
  40a6d4:	add	w3, w0, w0, lsl #2
  40a6d8:	lsl	w3, w3, #2
  40a6dc:	add	w3, w3, #0x1
  40a6e0:	and	w3, w3, #0xfff00fff
  40a6e4:	eor	w3, w3, w2
  40a6e8:	sdiv	w0, w3, w1
  40a6ec:	msub	w0, w0, w1, w3
  40a6f0:	add	w0, w0, #0x6
  40a6f4:	add	w3, w0, w0, lsl #2
  40a6f8:	lsl	w3, w3, #2
  40a6fc:	add	w3, w3, #0x1
  40a700:	and	w3, w3, #0xfff00fff
  40a704:	eor	w3, w3, w2
  40a708:	sdiv	w0, w3, w1
  40a70c:	msub	w0, w0, w1, w3
  40a710:	add	w0, w0, #0x6
  40a714:	add	w3, w0, w0, lsl #2
  40a718:	lsl	w3, w3, #2
  40a71c:	add	w3, w3, #0x1
  40a720:	and	w3, w3, #0xfff00fff
  40a724:	eor	w3, w3, w2
  40a728:	sdiv	w0, w3, w1
  40a72c:	msub	w0, w0, w1, w3
  40a730:	add	w0, w0, #0x6
  40a734:	add	w3, w0, w0, lsl #2
  40a738:	lsl	w3, w3, #2
  40a73c:	add	w3, w3, #0x1
  40a740:	and	w3, w3, #0xfff00fff
  40a744:	eor	w3, w3, w2
  40a748:	sdiv	w0, w3, w1
  40a74c:	msub	w0, w0, w1, w3
  40a750:	add	w0, w0, #0x6
  40a754:	add	w3, w0, w0, lsl #2
  40a758:	lsl	w3, w3, #2
  40a75c:	add	w3, w3, #0x1
  40a760:	and	w3, w3, #0xfff00fff
  40a764:	eor	w3, w3, w2
  40a768:	sdiv	w0, w3, w1
  40a76c:	msub	w0, w0, w1, w3
  40a770:	add	w0, w0, #0x6
  40a774:	add	w3, w0, w0, lsl #2
  40a778:	lsl	w3, w3, #2
  40a77c:	add	w3, w3, #0x1
  40a780:	and	w3, w3, #0xfff00fff
  40a784:	eor	w3, w3, w2
  40a788:	sdiv	w0, w3, w1
  40a78c:	msub	w0, w0, w1, w3
  40a790:	add	w0, w0, #0x6
  40a794:	add	w3, w0, w0, lsl #2
  40a798:	lsl	w3, w3, #2
  40a79c:	add	w3, w3, #0x1
  40a7a0:	and	w3, w3, #0xfff00fff
  40a7a4:	eor	w3, w3, w2
  40a7a8:	sdiv	w0, w3, w1
  40a7ac:	msub	w0, w0, w1, w3
  40a7b0:	add	w0, w0, #0x6
  40a7b4:	add	w3, w0, w0, lsl #2
  40a7b8:	lsl	w3, w3, #2
  40a7bc:	add	w3, w3, #0x1
  40a7c0:	and	w3, w3, #0xfff00fff
  40a7c4:	eor	w3, w3, w2
  40a7c8:	sdiv	w0, w3, w1
  40a7cc:	msub	w0, w0, w1, w3
  40a7d0:	add	w0, w0, #0x6
  40a7d4:	add	w3, w0, w0, lsl #2
  40a7d8:	lsl	w3, w3, #2
  40a7dc:	add	w3, w3, #0x1
  40a7e0:	and	w3, w3, #0xfff00fff
  40a7e4:	eor	w3, w3, w2
  40a7e8:	sdiv	w0, w3, w1
  40a7ec:	msub	w0, w0, w1, w3
  40a7f0:	add	w0, w0, #0x6
  40a7f4:	add	w3, w0, w0, lsl #2
  40a7f8:	lsl	w3, w3, #2
  40a7fc:	add	w3, w3, #0x1
  40a800:	and	w3, w3, #0xfff00fff
  40a804:	eor	w3, w3, w2
  40a808:	sdiv	w0, w3, w1
  40a80c:	msub	w0, w0, w1, w3
  40a810:	add	w0, w0, #0x6
  40a814:	add	w3, w0, w0, lsl #2
  40a818:	lsl	w3, w3, #2
  40a81c:	add	w3, w3, #0x1
  40a820:	and	w3, w3, #0xfff00fff
  40a824:	eor	w3, w3, w2
  40a828:	sdiv	w0, w3, w1
  40a82c:	msub	w0, w0, w1, w3
  40a830:	add	w0, w0, #0x6
  40a834:	add	w3, w0, w0, lsl #2
  40a838:	lsl	w3, w3, #2
  40a83c:	add	w3, w3, #0x1
  40a840:	and	w3, w3, #0xfff00fff
  40a844:	eor	w3, w3, w2
  40a848:	sdiv	w0, w3, w1
  40a84c:	msub	w0, w0, w1, w3
  40a850:	add	w0, w0, #0x6
  40a854:	add	w3, w0, w0, lsl #2
  40a858:	lsl	w3, w3, #2
  40a85c:	add	w3, w3, #0x1
  40a860:	and	w3, w3, #0xfff00fff
  40a864:	eor	w3, w3, w2
  40a868:	sdiv	w0, w3, w1
  40a86c:	msub	w0, w0, w1, w3
  40a870:	add	w0, w0, #0x6
  40a874:	add	w3, w0, w0, lsl #2
  40a878:	lsl	w3, w3, #2
  40a87c:	add	w3, w3, #0x1
  40a880:	and	w3, w3, #0xfff00fff
  40a884:	eor	w3, w3, w2
  40a888:	sdiv	w0, w3, w1
  40a88c:	msub	w0, w0, w1, w3
  40a890:	add	w0, w0, #0x6
  40a894:	add	w3, w0, w0, lsl #2
  40a898:	lsl	w3, w3, #2
  40a89c:	add	w3, w3, #0x1
  40a8a0:	and	w3, w3, #0xfff00fff
  40a8a4:	eor	w3, w3, w2
  40a8a8:	sdiv	w0, w3, w1
  40a8ac:	msub	w0, w0, w1, w3
  40a8b0:	add	w0, w0, #0x6
  40a8b4:	add	w3, w0, w0, lsl #2
  40a8b8:	lsl	w3, w3, #2
  40a8bc:	add	w3, w3, #0x1
  40a8c0:	and	w3, w3, #0xfff00fff
  40a8c4:	eor	w3, w3, w2
  40a8c8:	sdiv	w0, w3, w1
  40a8cc:	msub	w0, w0, w1, w3
  40a8d0:	add	w0, w0, #0x6
  40a8d4:	add	w3, w0, w0, lsl #2
  40a8d8:	lsl	w3, w3, #2
  40a8dc:	add	w3, w3, #0x1
  40a8e0:	and	w3, w3, #0xfff00fff
  40a8e4:	eor	w3, w3, w2
  40a8e8:	sdiv	w0, w3, w1
  40a8ec:	msub	w0, w0, w1, w3
  40a8f0:	add	w0, w0, #0x6
  40a8f4:	add	w3, w0, w0, lsl #2
  40a8f8:	lsl	w3, w3, #2
  40a8fc:	add	w3, w3, #0x1
  40a900:	and	w3, w3, #0xfff00fff
  40a904:	eor	w3, w3, w2
  40a908:	sdiv	w0, w3, w1
  40a90c:	msub	w0, w0, w1, w3
  40a910:	add	w0, w0, #0x6
  40a914:	add	w3, w0, w0, lsl #2
  40a918:	lsl	w3, w3, #2
  40a91c:	add	w3, w3, #0x1
  40a920:	and	w3, w3, #0xfff00fff
  40a924:	eor	w3, w3, w2
  40a928:	sdiv	w0, w3, w1
  40a92c:	msub	w0, w0, w1, w3
  40a930:	add	w0, w0, #0x6
  40a934:	add	w3, w0, w0, lsl #2
  40a938:	lsl	w3, w3, #2
  40a93c:	add	w3, w3, #0x1
  40a940:	and	w3, w3, #0xfff00fff
  40a944:	eor	w3, w3, w2
  40a948:	sdiv	w0, w3, w1
  40a94c:	msub	w0, w0, w1, w3
  40a950:	add	w0, w0, #0x6
  40a954:	add	w3, w0, w0, lsl #2
  40a958:	lsl	w3, w3, #2
  40a95c:	add	w3, w3, #0x1
  40a960:	and	w3, w3, #0xfff00fff
  40a964:	eor	w3, w3, w2
  40a968:	sdiv	w0, w3, w1
  40a96c:	msub	w0, w0, w1, w3
  40a970:	add	w0, w0, #0x6
  40a974:	add	w3, w0, w0, lsl #2
  40a978:	lsl	w3, w3, #2
  40a97c:	add	w3, w3, #0x1
  40a980:	and	w3, w3, #0xfff00fff
  40a984:	eor	w3, w3, w2
  40a988:	sdiv	w0, w3, w1
  40a98c:	msub	w0, w0, w1, w3
  40a990:	add	w0, w0, #0x6
  40a994:	add	w3, w0, w0, lsl #2
  40a998:	lsl	w3, w3, #2
  40a99c:	add	w3, w3, #0x1
  40a9a0:	and	w3, w3, #0xfff00fff
  40a9a4:	eor	w3, w3, w2
  40a9a8:	sdiv	w0, w3, w1
  40a9ac:	msub	w0, w0, w1, w3
  40a9b0:	add	w0, w0, #0x6
  40a9b4:	add	w3, w0, w0, lsl #2
  40a9b8:	lsl	w3, w3, #2
  40a9bc:	add	w3, w3, #0x1
  40a9c0:	and	w3, w3, #0xfff00fff
  40a9c4:	eor	w3, w3, w2
  40a9c8:	sdiv	w0, w3, w1
  40a9cc:	msub	w0, w0, w1, w3
  40a9d0:	add	w0, w0, #0x6
  40a9d4:	add	w3, w0, w0, lsl #2
  40a9d8:	lsl	w3, w3, #2
  40a9dc:	add	w3, w3, #0x1
  40a9e0:	and	w3, w3, #0xfff00fff
  40a9e4:	eor	w3, w3, w2
  40a9e8:	sdiv	w0, w3, w1
  40a9ec:	msub	w0, w0, w1, w3
  40a9f0:	add	w0, w0, #0x6
  40a9f4:	add	w3, w0, w0, lsl #2
  40a9f8:	lsl	w3, w3, #2
  40a9fc:	add	w3, w3, #0x1
  40aa00:	and	w3, w3, #0xfff00fff
  40aa04:	eor	w3, w3, w2
  40aa08:	sdiv	w0, w3, w1
  40aa0c:	msub	w0, w0, w1, w3
  40aa10:	add	w0, w0, #0x6
  40aa14:	add	w3, w0, w0, lsl #2
  40aa18:	lsl	w3, w3, #2
  40aa1c:	add	w3, w3, #0x1
  40aa20:	and	w3, w3, #0xfff00fff
  40aa24:	eor	w3, w3, w2
  40aa28:	sdiv	w0, w3, w1
  40aa2c:	msub	w0, w0, w1, w3
  40aa30:	add	w0, w0, #0x6
  40aa34:	add	w3, w0, w0, lsl #2
  40aa38:	lsl	w3, w3, #2
  40aa3c:	add	w3, w3, #0x1
  40aa40:	and	w3, w3, #0xfff00fff
  40aa44:	eor	w3, w3, w2
  40aa48:	sdiv	w0, w3, w1
  40aa4c:	msub	w0, w0, w1, w3
  40aa50:	add	w0, w0, #0x6
  40aa54:	add	w3, w0, w0, lsl #2
  40aa58:	lsl	w3, w3, #2
  40aa5c:	add	w3, w3, #0x1
  40aa60:	and	w3, w3, #0xfff00fff
  40aa64:	eor	w3, w3, w2
  40aa68:	sdiv	w0, w3, w1
  40aa6c:	msub	w0, w0, w1, w3
  40aa70:	add	w0, w0, #0x6
  40aa74:	add	w3, w0, w0, lsl #2
  40aa78:	lsl	w3, w3, #2
  40aa7c:	add	w3, w3, #0x1
  40aa80:	and	w3, w3, #0xfff00fff
  40aa84:	eor	w3, w3, w2
  40aa88:	sdiv	w0, w3, w1
  40aa8c:	msub	w0, w0, w1, w3
  40aa90:	add	w0, w0, #0x6
  40aa94:	add	w3, w0, w0, lsl #2
  40aa98:	lsl	w3, w3, #2
  40aa9c:	add	w3, w3, #0x1
  40aaa0:	and	w3, w3, #0xfff00fff
  40aaa4:	eor	w3, w3, w2
  40aaa8:	sdiv	w0, w3, w1
  40aaac:	msub	w0, w0, w1, w3
  40aab0:	add	w0, w0, #0x6
  40aab4:	add	w3, w0, w0, lsl #2
  40aab8:	lsl	w3, w3, #2
  40aabc:	add	w3, w3, #0x1
  40aac0:	and	w3, w3, #0xfff00fff
  40aac4:	eor	w3, w3, w2
  40aac8:	sdiv	w0, w3, w1
  40aacc:	msub	w0, w0, w1, w3
  40aad0:	add	w0, w0, #0x6
  40aad4:	add	w3, w0, w0, lsl #2
  40aad8:	lsl	w3, w3, #2
  40aadc:	add	w3, w3, #0x1
  40aae0:	and	w3, w3, #0xfff00fff
  40aae4:	eor	w3, w3, w2
  40aae8:	sdiv	w0, w3, w1
  40aaec:	msub	w0, w0, w1, w3
  40aaf0:	add	w0, w0, #0x6
  40aaf4:	add	w3, w0, w0, lsl #2
  40aaf8:	lsl	w3, w3, #2
  40aafc:	add	w3, w3, #0x1
  40ab00:	and	w3, w3, #0xfff00fff
  40ab04:	eor	w3, w3, w2
  40ab08:	sdiv	w0, w3, w1
  40ab0c:	msub	w0, w0, w1, w3
  40ab10:	add	w0, w0, #0x6
  40ab14:	add	w3, w0, w0, lsl #2
  40ab18:	lsl	w3, w3, #2
  40ab1c:	add	w3, w3, #0x1
  40ab20:	and	w3, w3, #0xfff00fff
  40ab24:	eor	w3, w3, w2
  40ab28:	sdiv	w0, w3, w1
  40ab2c:	msub	w0, w0, w1, w3
  40ab30:	add	w0, w0, #0x6
  40ab34:	add	w3, w0, w0, lsl #2
  40ab38:	lsl	w3, w3, #2
  40ab3c:	add	w3, w3, #0x1
  40ab40:	and	w3, w3, #0xfff00fff
  40ab44:	eor	w3, w3, w2
  40ab48:	sdiv	w0, w3, w1
  40ab4c:	msub	w0, w0, w1, w3
  40ab50:	add	w0, w0, #0x6
  40ab54:	add	w3, w0, w0, lsl #2
  40ab58:	lsl	w3, w3, #2
  40ab5c:	add	w3, w3, #0x1
  40ab60:	and	w3, w3, #0xfff00fff
  40ab64:	eor	w3, w3, w2
  40ab68:	sdiv	w0, w3, w1
  40ab6c:	msub	w0, w0, w1, w3
  40ab70:	add	w0, w0, #0x6
  40ab74:	add	w3, w0, w0, lsl #2
  40ab78:	lsl	w3, w3, #2
  40ab7c:	add	w3, w3, #0x1
  40ab80:	and	w3, w3, #0xfff00fff
  40ab84:	eor	w3, w3, w2
  40ab88:	sdiv	w0, w3, w1
  40ab8c:	msub	w0, w0, w1, w3
  40ab90:	add	w0, w0, #0x6
  40ab94:	add	w3, w0, w0, lsl #2
  40ab98:	lsl	w3, w3, #2
  40ab9c:	add	w3, w3, #0x1
  40aba0:	and	w3, w3, #0xfff00fff
  40aba4:	eor	w3, w3, w2
  40aba8:	sdiv	w0, w3, w1
  40abac:	msub	w0, w0, w1, w3
  40abb0:	add	w0, w0, #0x6
  40abb4:	add	w3, w0, w0, lsl #2
  40abb8:	lsl	w3, w3, #2
  40abbc:	add	w3, w3, #0x1
  40abc0:	and	w3, w3, #0xfff00fff
  40abc4:	eor	w3, w3, w2
  40abc8:	sdiv	w0, w3, w1
  40abcc:	msub	w0, w0, w1, w3
  40abd0:	add	w0, w0, #0x6
  40abd4:	add	w3, w0, w0, lsl #2
  40abd8:	lsl	w3, w3, #2
  40abdc:	add	w3, w3, #0x1
  40abe0:	and	w3, w3, #0xfff00fff
  40abe4:	eor	w3, w3, w2
  40abe8:	sdiv	w0, w3, w1
  40abec:	msub	w0, w0, w1, w3
  40abf0:	add	w0, w0, #0x6
  40abf4:	add	w3, w0, w0, lsl #2
  40abf8:	lsl	w3, w3, #2
  40abfc:	add	w3, w3, #0x1
  40ac00:	and	w3, w3, #0xfff00fff
  40ac04:	eor	w3, w3, w2
  40ac08:	sdiv	w0, w3, w1
  40ac0c:	msub	w0, w0, w1, w3
  40ac10:	add	w0, w0, #0x6
  40ac14:	add	w3, w0, w0, lsl #2
  40ac18:	lsl	w3, w3, #2
  40ac1c:	add	w3, w3, #0x1
  40ac20:	and	w3, w3, #0xfff00fff
  40ac24:	eor	w3, w3, w2
  40ac28:	sdiv	w0, w3, w1
  40ac2c:	msub	w0, w0, w1, w3
  40ac30:	add	w0, w0, #0x6
  40ac34:	add	w3, w0, w0, lsl #2
  40ac38:	lsl	w3, w3, #2
  40ac3c:	add	w3, w3, #0x1
  40ac40:	and	w3, w3, #0xfff00fff
  40ac44:	eor	w3, w3, w2
  40ac48:	sdiv	w0, w3, w1
  40ac4c:	msub	w0, w0, w1, w3
  40ac50:	add	w0, w0, #0x6
  40ac54:	add	w3, w0, w0, lsl #2
  40ac58:	lsl	w3, w3, #2
  40ac5c:	add	w3, w3, #0x1
  40ac60:	and	w3, w3, #0xfff00fff
  40ac64:	eor	w3, w3, w2
  40ac68:	sdiv	w0, w3, w1
  40ac6c:	msub	w0, w0, w1, w3
  40ac70:	add	w0, w0, #0x6
  40ac74:	add	w3, w0, w0, lsl #2
  40ac78:	lsl	w3, w3, #2
  40ac7c:	add	w3, w3, #0x1
  40ac80:	and	w3, w3, #0xfff00fff
  40ac84:	eor	w3, w3, w2
  40ac88:	sdiv	w0, w3, w1
  40ac8c:	msub	w0, w0, w1, w3
  40ac90:	add	w0, w0, #0x6
  40ac94:	add	w3, w0, w0, lsl #2
  40ac98:	lsl	w3, w3, #2
  40ac9c:	add	w3, w3, #0x1
  40aca0:	and	w3, w3, #0xfff00fff
  40aca4:	eor	w3, w3, w2
  40aca8:	sdiv	w0, w3, w1
  40acac:	msub	w0, w0, w1, w3
  40acb0:	add	w0, w0, #0x6
  40acb4:	add	w3, w0, w0, lsl #2
  40acb8:	lsl	w3, w3, #2
  40acbc:	add	w3, w3, #0x1
  40acc0:	and	w3, w3, #0xfff00fff
  40acc4:	eor	w3, w3, w2
  40acc8:	sdiv	w0, w3, w1
  40accc:	msub	w0, w0, w1, w3
  40acd0:	add	w0, w0, #0x6
  40acd4:	add	w3, w0, w0, lsl #2
  40acd8:	lsl	w3, w3, #2
  40acdc:	add	w3, w3, #0x1
  40ace0:	and	w3, w3, #0xfff00fff
  40ace4:	eor	w3, w3, w2
  40ace8:	sdiv	w0, w3, w1
  40acec:	msub	w0, w0, w1, w3
  40acf0:	add	w0, w0, #0x6
  40acf4:	add	w3, w0, w0, lsl #2
  40acf8:	lsl	w3, w3, #2
  40acfc:	add	w3, w3, #0x1
  40ad00:	and	w3, w3, #0xfff00fff
  40ad04:	eor	w3, w3, w2
  40ad08:	sdiv	w0, w3, w1
  40ad0c:	msub	w0, w0, w1, w3
  40ad10:	add	w0, w0, #0x6
  40ad14:	add	w3, w0, w0, lsl #2
  40ad18:	lsl	w3, w3, #2
  40ad1c:	add	w3, w3, #0x1
  40ad20:	and	w3, w3, #0xfff00fff
  40ad24:	eor	w3, w3, w2
  40ad28:	sdiv	w0, w3, w1
  40ad2c:	msub	w0, w0, w1, w3
  40ad30:	add	w0, w0, #0x6
  40ad34:	add	w3, w0, w0, lsl #2
  40ad38:	lsl	w3, w3, #2
  40ad3c:	add	w3, w3, #0x1
  40ad40:	and	w3, w3, #0xfff00fff
  40ad44:	eor	w3, w3, w2
  40ad48:	sdiv	w0, w3, w1
  40ad4c:	msub	w0, w0, w1, w3
  40ad50:	add	w0, w0, #0x6
  40ad54:	add	w3, w0, w0, lsl #2
  40ad58:	lsl	w3, w3, #2
  40ad5c:	add	w3, w3, #0x1
  40ad60:	and	w3, w3, #0xfff00fff
  40ad64:	eor	w3, w3, w2
  40ad68:	sdiv	w0, w3, w1
  40ad6c:	msub	w0, w0, w1, w3
  40ad70:	add	w0, w0, #0x6
  40ad74:	add	w3, w0, w0, lsl #2
  40ad78:	lsl	w3, w3, #2
  40ad7c:	add	w3, w3, #0x1
  40ad80:	and	w3, w3, #0xfff00fff
  40ad84:	eor	w3, w3, w2
  40ad88:	sdiv	w0, w3, w1
  40ad8c:	msub	w0, w0, w1, w3
  40ad90:	add	w0, w0, #0x6
  40ad94:	add	w3, w0, w0, lsl #2
  40ad98:	lsl	w3, w3, #2
  40ad9c:	add	w3, w3, #0x1
  40ada0:	and	w3, w3, #0xfff00fff
  40ada4:	eor	w3, w3, w2
  40ada8:	sdiv	w0, w3, w1
  40adac:	msub	w0, w0, w1, w3
  40adb0:	add	w0, w0, #0x6
  40adb4:	add	w3, w0, w0, lsl #2
  40adb8:	lsl	w3, w3, #2
  40adbc:	add	w3, w3, #0x1
  40adc0:	and	w3, w3, #0xfff00fff
  40adc4:	eor	w3, w3, w2
  40adc8:	sdiv	w0, w3, w1
  40adcc:	msub	w0, w0, w1, w3
  40add0:	add	w0, w0, #0x6
  40add4:	add	w3, w0, w0, lsl #2
  40add8:	lsl	w3, w3, #2
  40addc:	add	w3, w3, #0x1
  40ade0:	and	w3, w3, #0xfff00fff
  40ade4:	eor	w3, w3, w2
  40ade8:	sdiv	w0, w3, w1
  40adec:	msub	w0, w0, w1, w3
  40adf0:	add	w0, w0, #0x6
  40adf4:	add	w3, w0, w0, lsl #2
  40adf8:	lsl	w3, w3, #2
  40adfc:	add	w3, w3, #0x1
  40ae00:	and	w3, w3, #0xfff00fff
  40ae04:	eor	w3, w3, w2
  40ae08:	sdiv	w0, w3, w1
  40ae0c:	msub	w0, w0, w1, w3
  40ae10:	add	w0, w0, #0x6
  40ae14:	add	w3, w0, w0, lsl #2
  40ae18:	lsl	w3, w3, #2
  40ae1c:	add	w3, w3, #0x1
  40ae20:	and	w3, w3, #0xfff00fff
  40ae24:	eor	w3, w3, w2
  40ae28:	sdiv	w0, w3, w1
  40ae2c:	msub	w0, w0, w1, w3
  40ae30:	add	w0, w0, #0x6
  40ae34:	add	w3, w0, w0, lsl #2
  40ae38:	lsl	w3, w3, #2
  40ae3c:	add	w3, w3, #0x1
  40ae40:	and	w3, w3, #0xfff00fff
  40ae44:	eor	w3, w3, w2
  40ae48:	sdiv	w0, w3, w1
  40ae4c:	msub	w0, w0, w1, w3
  40ae50:	add	w0, w0, #0x6
  40ae54:	add	w3, w0, w0, lsl #2
  40ae58:	lsl	w3, w3, #2
  40ae5c:	add	w3, w3, #0x1
  40ae60:	and	w3, w3, #0xfff00fff
  40ae64:	eor	w3, w3, w2
  40ae68:	sdiv	w0, w3, w1
  40ae6c:	msub	w0, w0, w1, w3
  40ae70:	add	w0, w0, #0x6
  40ae74:	add	w3, w0, w0, lsl #2
  40ae78:	lsl	w3, w3, #2
  40ae7c:	add	w3, w3, #0x1
  40ae80:	and	w3, w3, #0xfff00fff
  40ae84:	eor	w3, w3, w2
  40ae88:	sdiv	w0, w3, w1
  40ae8c:	msub	w0, w0, w1, w3
  40ae90:	add	w0, w0, #0x6
  40ae94:	add	w3, w0, w0, lsl #2
  40ae98:	lsl	w3, w3, #2
  40ae9c:	add	w3, w3, #0x1
  40aea0:	and	w3, w3, #0xfff00fff
  40aea4:	eor	w3, w3, w2
  40aea8:	sdiv	w0, w3, w1
  40aeac:	msub	w0, w0, w1, w3
  40aeb0:	add	w0, w0, #0x6
  40aeb4:	add	w3, w0, w0, lsl #2
  40aeb8:	lsl	w3, w3, #2
  40aebc:	add	w3, w3, #0x1
  40aec0:	and	w3, w3, #0xfff00fff
  40aec4:	eor	w3, w3, w2
  40aec8:	sdiv	w0, w3, w1
  40aecc:	msub	w0, w0, w1, w3
  40aed0:	add	w0, w0, #0x6
  40aed4:	add	w3, w0, w0, lsl #2
  40aed8:	lsl	w3, w3, #2
  40aedc:	add	w3, w3, #0x1
  40aee0:	and	w3, w3, #0xfff00fff
  40aee4:	eor	w3, w3, w2
  40aee8:	sdiv	w0, w3, w1
  40aeec:	msub	w0, w0, w1, w3
  40aef0:	add	w0, w0, #0x6
  40aef4:	add	w3, w0, w0, lsl #2
  40aef8:	lsl	w3, w3, #2
  40aefc:	add	w3, w3, #0x1
  40af00:	and	w3, w3, #0xfff00fff
  40af04:	eor	w3, w3, w2
  40af08:	sdiv	w0, w3, w1
  40af0c:	msub	w0, w0, w1, w3
  40af10:	add	w0, w0, #0x6
  40af14:	add	w3, w0, w0, lsl #2
  40af18:	lsl	w3, w3, #2
  40af1c:	add	w3, w3, #0x1
  40af20:	and	w3, w3, #0xfff00fff
  40af24:	eor	w3, w3, w2
  40af28:	sdiv	w0, w3, w1
  40af2c:	msub	w0, w0, w1, w3
  40af30:	add	w0, w0, #0x6
  40af34:	add	w3, w0, w0, lsl #2
  40af38:	lsl	w3, w3, #2
  40af3c:	add	w3, w3, #0x1
  40af40:	and	w3, w3, #0xfff00fff
  40af44:	eor	w3, w3, w2
  40af48:	sdiv	w0, w3, w1
  40af4c:	msub	w0, w0, w1, w3
  40af50:	add	w0, w0, #0x6
  40af54:	add	w3, w0, w0, lsl #2
  40af58:	lsl	w3, w3, #2
  40af5c:	add	w3, w3, #0x1
  40af60:	and	w3, w3, #0xfff00fff
  40af64:	eor	w3, w3, w2
  40af68:	sdiv	w0, w3, w1
  40af6c:	msub	w0, w0, w1, w3
  40af70:	add	w0, w0, #0x6
  40af74:	add	w3, w0, w0, lsl #2
  40af78:	lsl	w3, w3, #2
  40af7c:	add	w3, w3, #0x1
  40af80:	and	w3, w3, #0xfff00fff
  40af84:	eor	w3, w3, w2
  40af88:	sdiv	w0, w3, w1
  40af8c:	msub	w0, w0, w1, w3
  40af90:	add	w0, w0, #0x6
  40af94:	add	w3, w0, w0, lsl #2
  40af98:	lsl	w3, w3, #2
  40af9c:	add	w3, w3, #0x1
  40afa0:	and	w3, w3, #0xfff00fff
  40afa4:	eor	w3, w3, w2
  40afa8:	sdiv	w0, w3, w1
  40afac:	msub	w0, w0, w1, w3
  40afb0:	add	w0, w0, #0x6
  40afb4:	add	w3, w0, w0, lsl #2
  40afb8:	lsl	w3, w3, #2
  40afbc:	add	w3, w3, #0x1
  40afc0:	and	w3, w3, #0xfff00fff
  40afc4:	eor	w3, w3, w2
  40afc8:	sdiv	w0, w3, w1
  40afcc:	msub	w0, w0, w1, w3
  40afd0:	add	w0, w0, #0x6
  40afd4:	add	w3, w0, w0, lsl #2
  40afd8:	lsl	w3, w3, #2
  40afdc:	add	w3, w3, #0x1
  40afe0:	and	w3, w3, #0xfff00fff
  40afe4:	eor	w3, w3, w2
  40afe8:	sdiv	w0, w3, w1
  40afec:	msub	w0, w0, w1, w3
  40aff0:	add	w0, w0, #0x6
  40aff4:	add	w3, w0, w0, lsl #2
  40aff8:	lsl	w3, w3, #2
  40affc:	add	w3, w3, #0x1
  40b000:	and	w3, w3, #0xfff00fff
  40b004:	eor	w3, w3, w2
  40b008:	sdiv	w0, w3, w1
  40b00c:	msub	w0, w0, w1, w3
  40b010:	add	w0, w0, #0x6
  40b014:	add	w3, w0, w0, lsl #2
  40b018:	lsl	w3, w3, #2
  40b01c:	add	w3, w3, #0x1
  40b020:	and	w3, w3, #0xfff00fff
  40b024:	eor	w3, w3, w2
  40b028:	sdiv	w0, w3, w1
  40b02c:	msub	w0, w0, w1, w3
  40b030:	add	w0, w0, #0x6
  40b034:	add	w3, w0, w0, lsl #2
  40b038:	lsl	w3, w3, #2
  40b03c:	add	w3, w3, #0x1
  40b040:	and	w3, w3, #0xfff00fff
  40b044:	eor	w3, w3, w2
  40b048:	sdiv	w0, w3, w1
  40b04c:	msub	w0, w0, w1, w3
  40b050:	add	w0, w0, #0x6
  40b054:	add	w3, w0, w0, lsl #2
  40b058:	lsl	w3, w3, #2
  40b05c:	add	w3, w3, #0x1
  40b060:	and	w3, w3, #0xfff00fff
  40b064:	eor	w3, w3, w2
  40b068:	sdiv	w0, w3, w1
  40b06c:	msub	w0, w0, w1, w3
  40b070:	add	w0, w0, #0x6
  40b074:	add	w3, w0, w0, lsl #2
  40b078:	lsl	w3, w3, #2
  40b07c:	add	w3, w3, #0x1
  40b080:	and	w3, w3, #0xfff00fff
  40b084:	eor	w3, w3, w2
  40b088:	sdiv	w0, w3, w1
  40b08c:	msub	w0, w0, w1, w3
  40b090:	add	w0, w0, #0x6
  40b094:	add	w3, w0, w0, lsl #2
  40b098:	lsl	w3, w3, #2
  40b09c:	add	w3, w3, #0x1
  40b0a0:	and	w3, w3, #0xfff00fff
  40b0a4:	eor	w3, w3, w2
  40b0a8:	sdiv	w0, w3, w1
  40b0ac:	msub	w0, w0, w1, w3
  40b0b0:	add	w0, w0, #0x6
  40b0b4:	add	w3, w0, w0, lsl #2
  40b0b8:	lsl	w3, w3, #2
  40b0bc:	add	w3, w3, #0x1
  40b0c0:	and	w3, w3, #0xfff00fff
  40b0c4:	eor	w3, w3, w2
  40b0c8:	sdiv	w0, w3, w1
  40b0cc:	msub	w0, w0, w1, w3
  40b0d0:	add	w0, w0, #0x6
  40b0d4:	add	w3, w0, w0, lsl #2
  40b0d8:	lsl	w3, w3, #2
  40b0dc:	add	w3, w3, #0x1
  40b0e0:	and	w3, w3, #0xfff00fff
  40b0e4:	eor	w3, w3, w2
  40b0e8:	sdiv	w0, w3, w1
  40b0ec:	msub	w0, w0, w1, w3
  40b0f0:	add	w0, w0, #0x6
  40b0f4:	add	w3, w0, w0, lsl #2
  40b0f8:	lsl	w3, w3, #2
  40b0fc:	add	w3, w3, #0x1
  40b100:	and	w3, w3, #0xfff00fff
  40b104:	eor	w3, w3, w2
  40b108:	sdiv	w0, w3, w1
  40b10c:	msub	w0, w0, w1, w3
  40b110:	add	w0, w0, #0x6
  40b114:	add	w3, w0, w0, lsl #2
  40b118:	lsl	w3, w3, #2
  40b11c:	add	w3, w3, #0x1
  40b120:	and	w3, w3, #0xfff00fff
  40b124:	eor	w3, w3, w2
  40b128:	sdiv	w0, w3, w1
  40b12c:	msub	w0, w0, w1, w3
  40b130:	add	w0, w0, #0x6
  40b134:	add	w3, w0, w0, lsl #2
  40b138:	lsl	w3, w3, #2
  40b13c:	add	w3, w3, #0x1
  40b140:	and	w3, w3, #0xfff00fff
  40b144:	eor	w3, w3, w2
  40b148:	sdiv	w0, w3, w1
  40b14c:	msub	w0, w0, w1, w3
  40b150:	add	w0, w0, #0x6
  40b154:	add	w3, w0, w0, lsl #2
  40b158:	lsl	w3, w3, #2
  40b15c:	add	w3, w3, #0x1
  40b160:	and	w3, w3, #0xfff00fff
  40b164:	eor	w3, w3, w2
  40b168:	sdiv	w0, w3, w1
  40b16c:	msub	w0, w0, w1, w3
  40b170:	add	w0, w0, #0x6
  40b174:	add	w3, w0, w0, lsl #2
  40b178:	lsl	w3, w3, #2
  40b17c:	add	w3, w3, #0x1
  40b180:	and	w3, w3, #0xfff00fff
  40b184:	eor	w3, w3, w2
  40b188:	sdiv	w0, w3, w1
  40b18c:	msub	w0, w0, w1, w3
  40b190:	add	w0, w0, #0x6
  40b194:	add	w3, w0, w0, lsl #2
  40b198:	lsl	w3, w3, #2
  40b19c:	add	w3, w3, #0x1
  40b1a0:	and	w3, w3, #0xfff00fff
  40b1a4:	eor	w3, w3, w2
  40b1a8:	sdiv	w0, w3, w1
  40b1ac:	msub	w0, w0, w1, w3
  40b1b0:	add	w0, w0, #0x6
  40b1b4:	add	w3, w0, w0, lsl #2
  40b1b8:	lsl	w3, w3, #2
  40b1bc:	add	w3, w3, #0x1
  40b1c0:	and	w3, w3, #0xfff00fff
  40b1c4:	eor	w3, w3, w2
  40b1c8:	sdiv	w0, w3, w1
  40b1cc:	msub	w0, w0, w1, w3
  40b1d0:	add	w0, w0, #0x6
  40b1d4:	add	w3, w0, w0, lsl #2
  40b1d8:	lsl	w3, w3, #2
  40b1dc:	add	w3, w3, #0x1
  40b1e0:	and	w3, w3, #0xfff00fff
  40b1e4:	eor	w3, w3, w2
  40b1e8:	sdiv	w0, w3, w1
  40b1ec:	msub	w0, w0, w1, w3
  40b1f0:	add	w0, w0, #0x6
  40b1f4:	add	w3, w0, w0, lsl #2
  40b1f8:	lsl	w3, w3, #2
  40b1fc:	add	w3, w3, #0x1
  40b200:	and	w3, w3, #0xfff00fff
  40b204:	eor	w3, w3, w2
  40b208:	sdiv	w0, w3, w1
  40b20c:	msub	w0, w0, w1, w3
  40b210:	add	w0, w0, #0x6
  40b214:	add	w3, w0, w0, lsl #2
  40b218:	lsl	w3, w3, #2
  40b21c:	add	w3, w3, #0x1
  40b220:	and	w3, w3, #0xfff00fff
  40b224:	eor	w3, w3, w2
  40b228:	sdiv	w0, w3, w1
  40b22c:	msub	w0, w0, w1, w3
  40b230:	add	w0, w0, #0x6
  40b234:	add	w3, w0, w0, lsl #2
  40b238:	lsl	w3, w3, #2
  40b23c:	add	w3, w3, #0x1
  40b240:	and	w3, w3, #0xfff00fff
  40b244:	eor	w3, w3, w2
  40b248:	sdiv	w0, w3, w1
  40b24c:	msub	w0, w0, w1, w3
  40b250:	add	w0, w0, #0x6
  40b254:	add	w3, w0, w0, lsl #2
  40b258:	lsl	w3, w3, #2
  40b25c:	add	w3, w3, #0x1
  40b260:	and	w3, w3, #0xfff00fff
  40b264:	eor	w3, w3, w2
  40b268:	sdiv	w0, w3, w1
  40b26c:	msub	w0, w0, w1, w3
  40b270:	add	w0, w0, #0x6
  40b274:	add	w3, w0, w0, lsl #2
  40b278:	lsl	w3, w3, #2
  40b27c:	add	w3, w3, #0x1
  40b280:	and	w3, w3, #0xfff00fff
  40b284:	eor	w3, w3, w2
  40b288:	sdiv	w0, w3, w1
  40b28c:	msub	w0, w0, w1, w3
  40b290:	add	w0, w0, #0x6
  40b294:	add	w3, w0, w0, lsl #2
  40b298:	lsl	w3, w3, #2
  40b29c:	add	w3, w3, #0x1
  40b2a0:	and	w3, w3, #0xfff00fff
  40b2a4:	eor	w3, w3, w2
  40b2a8:	sdiv	w0, w3, w1
  40b2ac:	msub	w0, w0, w1, w3
  40b2b0:	add	w0, w0, #0x6
  40b2b4:	add	w3, w0, w0, lsl #2
  40b2b8:	lsl	w3, w3, #2
  40b2bc:	add	w3, w3, #0x1
  40b2c0:	and	w3, w3, #0xfff00fff
  40b2c4:	eor	w3, w3, w2
  40b2c8:	sdiv	w0, w3, w1
  40b2cc:	msub	w0, w0, w1, w3
  40b2d0:	add	w0, w0, #0x6
  40b2d4:	add	w3, w0, w0, lsl #2
  40b2d8:	lsl	w3, w3, #2
  40b2dc:	add	w3, w3, #0x1
  40b2e0:	and	w3, w3, #0xfff00fff
  40b2e4:	eor	w3, w3, w2
  40b2e8:	sdiv	w0, w3, w1
  40b2ec:	msub	w0, w0, w1, w3
  40b2f0:	add	w0, w0, #0x6
  40b2f4:	add	w3, w0, w0, lsl #2
  40b2f8:	lsl	w3, w3, #2
  40b2fc:	add	w3, w3, #0x1
  40b300:	and	w3, w3, #0xfff00fff
  40b304:	eor	w3, w3, w2
  40b308:	sdiv	w0, w3, w1
  40b30c:	msub	w0, w0, w1, w3
  40b310:	add	w0, w0, #0x6
  40b314:	add	w3, w0, w0, lsl #2
  40b318:	lsl	w3, w3, #2
  40b31c:	add	w3, w3, #0x1
  40b320:	and	w3, w3, #0xfff00fff
  40b324:	eor	w3, w3, w2
  40b328:	sdiv	w0, w3, w1
  40b32c:	msub	w0, w0, w1, w3
  40b330:	add	w0, w0, #0x6
  40b334:	add	w3, w0, w0, lsl #2
  40b338:	lsl	w3, w3, #2
  40b33c:	add	w3, w3, #0x1
  40b340:	and	w3, w3, #0xfff00fff
  40b344:	eor	w3, w3, w2
  40b348:	sdiv	w0, w3, w1
  40b34c:	msub	w0, w0, w1, w3
  40b350:	add	w0, w0, #0x6
  40b354:	add	w3, w0, w0, lsl #2
  40b358:	lsl	w3, w3, #2
  40b35c:	add	w3, w3, #0x1
  40b360:	and	w3, w3, #0xfff00fff
  40b364:	eor	w3, w3, w2
  40b368:	sdiv	w0, w3, w1
  40b36c:	msub	w0, w0, w1, w3
  40b370:	add	w0, w0, #0x6
  40b374:	add	w3, w0, w0, lsl #2
  40b378:	lsl	w3, w3, #2
  40b37c:	add	w3, w3, #0x1
  40b380:	and	w3, w3, #0xfff00fff
  40b384:	eor	w3, w3, w2
  40b388:	sdiv	w0, w3, w1
  40b38c:	msub	w0, w0, w1, w3
  40b390:	add	w0, w0, #0x6
  40b394:	add	w3, w0, w0, lsl #2
  40b398:	lsl	w3, w3, #2
  40b39c:	add	w3, w3, #0x1
  40b3a0:	and	w3, w3, #0xfff00fff
  40b3a4:	eor	w3, w3, w2
  40b3a8:	sdiv	w0, w3, w1
  40b3ac:	msub	w0, w0, w1, w3
  40b3b0:	add	w0, w0, #0x6
  40b3b4:	add	w3, w0, w0, lsl #2
  40b3b8:	lsl	w3, w3, #2
  40b3bc:	add	w3, w3, #0x1
  40b3c0:	and	w3, w3, #0xfff00fff
  40b3c4:	eor	w3, w3, w2
  40b3c8:	sdiv	w0, w3, w1
  40b3cc:	msub	w0, w0, w1, w3
  40b3d0:	add	w0, w0, #0x6
  40b3d4:	add	w3, w0, w0, lsl #2
  40b3d8:	lsl	w3, w3, #2
  40b3dc:	add	w3, w3, #0x1
  40b3e0:	and	w3, w3, #0xfff00fff
  40b3e4:	eor	w3, w3, w2
  40b3e8:	sdiv	w0, w3, w1
  40b3ec:	msub	w0, w0, w1, w3
  40b3f0:	add	w0, w0, #0x6
  40b3f4:	add	w3, w0, w0, lsl #2
  40b3f8:	lsl	w3, w3, #2
  40b3fc:	add	w3, w3, #0x1
  40b400:	and	w3, w3, #0xfff00fff
  40b404:	eor	w3, w3, w2
  40b408:	sdiv	w0, w3, w1
  40b40c:	msub	w0, w0, w1, w3
  40b410:	add	w0, w0, #0x6
  40b414:	add	w3, w0, w0, lsl #2
  40b418:	lsl	w3, w3, #2
  40b41c:	add	w3, w3, #0x1
  40b420:	and	w3, w3, #0xfff00fff
  40b424:	eor	w3, w3, w2
  40b428:	sdiv	w0, w3, w1
  40b42c:	msub	w0, w0, w1, w3
  40b430:	add	w0, w0, #0x6
  40b434:	add	w3, w0, w0, lsl #2
  40b438:	lsl	w3, w3, #2
  40b43c:	add	w3, w3, #0x1
  40b440:	and	w3, w3, #0xfff00fff
  40b444:	eor	w3, w3, w2
  40b448:	sdiv	w0, w3, w1
  40b44c:	msub	w0, w0, w1, w3
  40b450:	add	w0, w0, #0x6
  40b454:	add	w3, w0, w0, lsl #2
  40b458:	lsl	w3, w3, #2
  40b45c:	add	w3, w3, #0x1
  40b460:	and	w3, w3, #0xfff00fff
  40b464:	eor	w3, w3, w2
  40b468:	sdiv	w0, w3, w1
  40b46c:	msub	w0, w0, w1, w3
  40b470:	add	w0, w0, #0x6
  40b474:	add	w3, w0, w0, lsl #2
  40b478:	lsl	w3, w3, #2
  40b47c:	add	w3, w3, #0x1
  40b480:	and	w3, w3, #0xfff00fff
  40b484:	eor	w3, w3, w2
  40b488:	sdiv	w0, w3, w1
  40b48c:	msub	w0, w0, w1, w3
  40b490:	add	w0, w0, #0x6
  40b494:	add	w3, w0, w0, lsl #2
  40b498:	lsl	w3, w3, #2
  40b49c:	add	w3, w3, #0x1
  40b4a0:	and	w3, w3, #0xfff00fff
  40b4a4:	eor	w3, w3, w2
  40b4a8:	sdiv	w0, w3, w1
  40b4ac:	msub	w0, w0, w1, w3
  40b4b0:	add	w0, w0, #0x6
  40b4b4:	add	w3, w0, w0, lsl #2
  40b4b8:	lsl	w3, w3, #2
  40b4bc:	add	w3, w3, #0x1
  40b4c0:	and	w3, w3, #0xfff00fff
  40b4c4:	eor	w3, w3, w2
  40b4c8:	sdiv	w0, w3, w1
  40b4cc:	msub	w0, w0, w1, w3
  40b4d0:	add	w0, w0, #0x6
  40b4d4:	add	w3, w0, w0, lsl #2
  40b4d8:	lsl	w3, w3, #2
  40b4dc:	add	w3, w3, #0x1
  40b4e0:	and	w3, w3, #0xfff00fff
  40b4e4:	eor	w3, w3, w2
  40b4e8:	sdiv	w0, w3, w1
  40b4ec:	msub	w0, w0, w1, w3
  40b4f0:	add	w0, w0, #0x6
  40b4f4:	add	w3, w0, w0, lsl #2
  40b4f8:	lsl	w3, w3, #2
  40b4fc:	add	w3, w3, #0x1
  40b500:	and	w3, w3, #0xfff00fff
  40b504:	eor	w3, w3, w2
  40b508:	sdiv	w0, w3, w1
  40b50c:	msub	w0, w0, w1, w3
  40b510:	add	w0, w0, #0x6
  40b514:	add	w3, w0, w0, lsl #2
  40b518:	lsl	w3, w3, #2
  40b51c:	add	w3, w3, #0x1
  40b520:	and	w3, w3, #0xfff00fff
  40b524:	eor	w3, w3, w2
  40b528:	sdiv	w0, w3, w1
  40b52c:	msub	w0, w0, w1, w3
  40b530:	add	w0, w0, #0x6
  40b534:	add	w3, w0, w0, lsl #2
  40b538:	lsl	w3, w3, #2
  40b53c:	add	w3, w3, #0x1
  40b540:	and	w3, w3, #0xfff00fff
  40b544:	eor	w3, w3, w2
  40b548:	sdiv	w0, w3, w1
  40b54c:	msub	w0, w0, w1, w3
  40b550:	add	w0, w0, #0x6
  40b554:	add	w3, w0, w0, lsl #2
  40b558:	lsl	w3, w3, #2
  40b55c:	add	w3, w3, #0x1
  40b560:	and	w3, w3, #0xfff00fff
  40b564:	eor	w3, w3, w2
  40b568:	sdiv	w0, w3, w1
  40b56c:	msub	w0, w0, w1, w3
  40b570:	add	w0, w0, #0x6
  40b574:	add	w3, w0, w0, lsl #2
  40b578:	lsl	w3, w3, #2
  40b57c:	add	w3, w3, #0x1
  40b580:	and	w3, w3, #0xfff00fff
  40b584:	eor	w3, w3, w2
  40b588:	sdiv	w0, w3, w1
  40b58c:	msub	w0, w0, w1, w3
  40b590:	add	w0, w0, #0x6
  40b594:	add	w3, w0, w0, lsl #2
  40b598:	lsl	w3, w3, #2
  40b59c:	add	w3, w3, #0x1
  40b5a0:	and	w3, w3, #0xfff00fff
  40b5a4:	eor	w3, w3, w2
  40b5a8:	sdiv	w0, w3, w1
  40b5ac:	msub	w0, w0, w1, w3
  40b5b0:	add	w0, w0, #0x6
  40b5b4:	add	w3, w0, w0, lsl #2
  40b5b8:	lsl	w3, w3, #2
  40b5bc:	add	w3, w3, #0x1
  40b5c0:	and	w3, w3, #0xfff00fff
  40b5c4:	eor	w3, w3, w2
  40b5c8:	sdiv	w0, w3, w1
  40b5cc:	msub	w0, w0, w1, w3
  40b5d0:	add	w0, w0, #0x6
  40b5d4:	add	w3, w0, w0, lsl #2
  40b5d8:	lsl	w3, w3, #2
  40b5dc:	add	w3, w3, #0x1
  40b5e0:	and	w3, w3, #0xfff00fff
  40b5e4:	eor	w3, w3, w2
  40b5e8:	sdiv	w0, w3, w1
  40b5ec:	msub	w0, w0, w1, w3
  40b5f0:	add	w0, w0, #0x6
  40b5f4:	add	w3, w0, w0, lsl #2
  40b5f8:	lsl	w3, w3, #2
  40b5fc:	add	w3, w3, #0x1
  40b600:	and	w3, w3, #0xfff00fff
  40b604:	eor	w3, w3, w2
  40b608:	sdiv	w0, w3, w1
  40b60c:	msub	w0, w0, w1, w3
  40b610:	add	w0, w0, #0x6
  40b614:	add	w3, w0, w0, lsl #2
  40b618:	lsl	w3, w3, #2
  40b61c:	add	w3, w3, #0x1
  40b620:	and	w3, w3, #0xfff00fff
  40b624:	eor	w3, w3, w2
  40b628:	sdiv	w0, w3, w1
  40b62c:	msub	w0, w0, w1, w3
  40b630:	add	w0, w0, #0x6
  40b634:	add	w3, w0, w0, lsl #2
  40b638:	lsl	w3, w3, #2
  40b63c:	add	w3, w3, #0x1
  40b640:	and	w3, w3, #0xfff00fff
  40b644:	eor	w3, w3, w2
  40b648:	sdiv	w0, w3, w1
  40b64c:	msub	w0, w0, w1, w3
  40b650:	add	w0, w0, #0x6
  40b654:	add	w3, w0, w0, lsl #2
  40b658:	lsl	w3, w3, #2
  40b65c:	add	w3, w3, #0x1
  40b660:	and	w3, w3, #0xfff00fff
  40b664:	eor	w3, w3, w2
  40b668:	sdiv	w0, w3, w1
  40b66c:	msub	w0, w0, w1, w3
  40b670:	add	w0, w0, #0x6
  40b674:	add	w3, w0, w0, lsl #2
  40b678:	lsl	w3, w3, #2
  40b67c:	add	w3, w3, #0x1
  40b680:	and	w3, w3, #0xfff00fff
  40b684:	eor	w3, w3, w2
  40b688:	sdiv	w0, w3, w1
  40b68c:	msub	w0, w0, w1, w3
  40b690:	add	w0, w0, #0x6
  40b694:	add	w3, w0, w0, lsl #2
  40b698:	lsl	w3, w3, #2
  40b69c:	add	w3, w3, #0x1
  40b6a0:	and	w3, w3, #0xfff00fff
  40b6a4:	eor	w3, w3, w2
  40b6a8:	sdiv	w0, w3, w1
  40b6ac:	msub	w0, w0, w1, w3
  40b6b0:	add	w0, w0, #0x6
  40b6b4:	add	w3, w0, w0, lsl #2
  40b6b8:	lsl	w3, w3, #2
  40b6bc:	add	w3, w3, #0x1
  40b6c0:	and	w3, w3, #0xfff00fff
  40b6c4:	eor	w3, w3, w2
  40b6c8:	sdiv	w0, w3, w1
  40b6cc:	msub	w0, w0, w1, w3
  40b6d0:	add	w0, w0, #0x6
  40b6d4:	add	w3, w0, w0, lsl #2
  40b6d8:	lsl	w3, w3, #2
  40b6dc:	add	w3, w3, #0x1
  40b6e0:	and	w3, w3, #0xfff00fff
  40b6e4:	eor	w3, w3, w2
  40b6e8:	sdiv	w0, w3, w1
  40b6ec:	msub	w0, w0, w1, w3
  40b6f0:	add	w0, w0, #0x6
  40b6f4:	add	w3, w0, w0, lsl #2
  40b6f8:	lsl	w3, w3, #2
  40b6fc:	add	w3, w3, #0x1
  40b700:	and	w3, w3, #0xfff00fff
  40b704:	eor	w3, w3, w2
  40b708:	sdiv	w0, w3, w1
  40b70c:	msub	w0, w0, w1, w3
  40b710:	add	w0, w0, #0x6
  40b714:	add	w3, w0, w0, lsl #2
  40b718:	lsl	w3, w3, #2
  40b71c:	add	w3, w3, #0x1
  40b720:	and	w3, w3, #0xfff00fff
  40b724:	eor	w3, w3, w2
  40b728:	sdiv	w0, w3, w1
  40b72c:	msub	w0, w0, w1, w3
  40b730:	add	w0, w0, #0x6
  40b734:	add	w0, w0, w0, lsl #2
  40b738:	lsl	w0, w0, #2
  40b73c:	add	w0, w0, #0x1
  40b740:	and	w0, w0, #0xfff00fff
  40b744:	eor	w0, w0, w2
  40b748:	sdiv	w3, w0, w1
  40b74c:	msub	w0, w3, w1, w0
  40b750:	add	w0, w0, #0x6
  40b754:	add	w0, w0, w0, lsl #2
  40b758:	lsl	w0, w0, #1
  40b75c:	mov	w3, w0
  40b760:	subs	w4, w4, #0x1
  40b764:	b.ne	400b78 <loop+0x18>  // b.any
  40b768:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	40c1cc <_setjmp>
bl	400b60 <loop>
bl	4009ac <m1_roi_end>
bl	400748 <m1roi_open>
bl	430ec0 <__ioctl>
bl	430ec0 <__ioctl>
